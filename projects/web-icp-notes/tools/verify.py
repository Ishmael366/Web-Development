import subprocess,re

def call(name,method,args='()',identity=None):
 command=['dfx']+(['--identity',identity] if identity else [])+['canister','--network','local','call',name,method,args]
 return subprocess.check_output(command,text=True).strip()
def assert_true(value):
 if 'true' not in value:raise AssertionError(value)
def assert_false(value):
 if 'false' not in value:raise AssertionError(value)
def new_identity():
 identities=subprocess.check_output(['dfx','identity','list'],text=True)
 if 'fixture-reviewer' not in identities:subprocess.run(['dfx','identity','new','fixture-reviewer','--storage-mode','plaintext'],check=True,stdout=subprocess.DEVNULL,stderr=subprocess.DEVNULL)
 return subprocess.check_output(['dfx','--identity','fixture-reviewer','identity','get-principal'],text=True).strip()

created=call('notes','createNote','("Fixture", "First note")');assert 'opt' in created and '0' in created,created
assert_true(call('notes','updateNote','(0, "Revised", "Updated note")'))
other=new_identity();assert_false(call('notes','deleteNote','(0)',identity='fixture-reviewer'))
subprocess.run(['dfx','canister','--network','local','install','notes','--mode','upgrade'],check=True)
assert 'Revised' in call('notes','readNotes');assert_true(call('notes','deleteNote','(0)'));print('Canister Notes ownership, CRUD and upgrade checks passed.')
