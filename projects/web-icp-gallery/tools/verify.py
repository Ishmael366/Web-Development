import subprocess,re

def call(name,method,args='()',identity=None):
 command=['dfx']+(['--identity',identity] if identity else [])+['canister','--network','local','call',name,method,args]
 return subprocess.check_output(command,text=True).strip().replace('_','')
def assert_true(value):
 if 'true' not in value:raise AssertionError(value)
def assert_false(value):
 if 'false' not in value:raise AssertionError(value)
def new_identity():
 identities=subprocess.check_output(['dfx','identity','list'],text=True)
 if 'fixture-reviewer' not in identities:subprocess.run(['dfx','identity','new','fixture-reviewer','--storage-mode','plaintext'],check=True,stdout=subprocess.DEVNULL,stderr=subprocess.DEVNULL)
 return subprocess.check_output(['dfx','--identity','fixture-reviewer','identity','get-principal'],text=True).strip()

owner=subprocess.check_output(['dfx','identity','get-principal'],text=True).strip();other=new_identity()
assert_true(call('market','faucet'));assert_true(call('market','faucet',identity='fixture-reviewer'))
created=call('market','mint','("Fixture artwork", "image/png", blob "fixture-bytes")');assert '0' in created,created
assert_false(call('market','listForSale','(0, 10)',identity='fixture-reviewer'));assert_true(call('market','listForSale','(0, 10)'));assert_true(call('market','buy','(0)',identity='fixture-reviewer'));assert_false(call('market','buy','(0)'))
assert '990' in call('market','balanceOf','(principal "'+other+'")');assert '1010' in call('market','balanceOf','(principal "'+owner+'")')
subprocess.run(['dfx','canister','--network','local','install','market','--mode','upgrade'],check=True)
assert other in call('market','gallery');assert '990' in call('market','balanceOf','(principal "'+other+'")');print('Gallery minting, listing authorization, virtual settlement and upgrade persistence passed.')
