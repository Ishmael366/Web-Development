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

owner=subprocess.check_output(['dfx','identity','get-principal'],text=True).strip();other=new_identity()
assert_true(call('token','faucet',identity='fixture-reviewer'));assert_false(call('token','faucet',identity='fixture-reviewer'))
assert_true(call('token','transfer','(principal "'+other+'", 25)'))
assert '35' in call('token','balanceOf','(principal "'+other+'")')
assert_false(call('token','transfer','(principal "'+owner+'", 999999999)',identity='fixture-reviewer'))
subprocess.run(['dfx','canister','--network','local','install','token','--mode','upgrade'],check=True)
assert '35' in call('token','balanceOf','(principal "'+other+'")');assert_false(call('token','faucet',identity='fixture-reviewer'));print('Token transfers, balances, faucet limits and upgrades passed.')
