from lib import *
S=json.load(open('S.json'));C='0xdb591ea2e5db886da872654d58f6cc584b68e7cc';O={}
for s,b in zip(S,mc([(C,cd('accountPosition(address)',['address'],[s])) for s in S])):
    if b and (I(b) or I(b,1)): O[s]=[I(b),I(b,1)];print(s,I(b)/1e18,I(b,1)/1e18)
json.dump(O,open('cool.json','w'))
