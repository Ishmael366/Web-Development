from pathlib import Path
import os,json,subprocess,sys
name=sys.argv[1];network=os.environ.get('DFX_NETWORK','local');ident=os.environ.get('CANISTER_ID_'+name.upper())
if not ident:ident=subprocess.check_output(['dfx','canister','--network',network,'id',name],text=True).strip()
Path('public/canister-config.json').write_text(json.dumps({'backend':ident,'network':network,'host':'http://127.0.0.1:4943' if network=='local' else 'https://icp-api.io'}))
