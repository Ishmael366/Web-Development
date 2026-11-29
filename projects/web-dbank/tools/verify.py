import subprocess,re

def call(name,method,args='()',identity=None):
 command=['dfx']+(['--identity',identity] if identity else [])+['canister','--network','local','call',name,method,args]
 return subprocess.check_output(command,text=True).strip()
def assert_true(value):
 if 'true' not in value:raise AssertionError(value)
def assert_false(value):
 if 'false' not in value:raise AssertionError(value)
def new_identity():
 subprocess.run(['dfx','identity','new','fixture-reviewer','--storage-mode','plaintext'],check=True)
 return subprocess.check_output(['dfx','--identity','fixture-reviewer','identity','get-principal'],text=True).strip()

assert_true(call('bank','topUp','(10.0)'));assert_false(call('bank','withdraw','(10000.0)'));assert_true(call('bank','withdraw','(50.0)'))
value=call('bank','readBalance');assert '260' in value,value
subprocess.run(['dfx','canister','--network','local','install','bank','--mode','upgrade'],check=True)
value=call('bank','readBalance');assert '260' in value,value
call('bank','compound');print('DBank balance, overdraft and upgrade checks passed.')
