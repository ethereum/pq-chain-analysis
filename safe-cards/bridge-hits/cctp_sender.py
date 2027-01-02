import json,urllib.request,subprocess,sys,time
def rc(h): return json.loads(subprocess.run(['cast','receipt',h,'--json'],capture_output=True,text=True).stdout)
def get(u):
    try: return json.load(urllib.request.urlopen(urllib.request.Request(u,headers={'user-agent':'curl/8'}),timeout=20))
    except Exception as e: return {'err':str(e)}
for h in sys.argv[1:]:
    print('==',h)
    for l in rc(h)['logs']:
        t=l['topics'];d=l['data'][2:]
        if t[0].startswith('0xff48c13e'):
            dom=int(d[:64],16);n=t[2];j=get(f'https://iris-api.circle.com/v2/messages/{dom}?nonce={n}');m=(j.get('messages') or [{}])[0];b=(m.get('decodedMessage') or {}).get('decodedMessageBody') or {}
            print('v2 domain',dom,'messageSender',b.get('messageSender'),'recipient',b.get('mintRecipient'),'amount',b.get('amount'),j.get('err'))
        elif t[0].startswith('0x58200b4c'):
            dom=int(d[:64],16);print('v1 domain',dom,'nonce',int(t[2],16),'body',d[192:192+64*5])
    time.sleep(.4)
