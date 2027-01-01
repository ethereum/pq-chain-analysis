# whotab.py LISTFILE > group.md : the table behind "whose money"
import sys,json
print('''# Who paid into these Safes, and the owners' share of what they hold today

Read from Etherscan's full lists (ETH, internal transfers, tokens) up to block 26,740,000 by `../beea/who.py` and `../46d3/strict.py`, drivers for `../../safe-owner-payments/held-today/held.py`. Amounts are at the block's prices, for tokens with a price. The three shares: an outflow takes every source in proportion; the newest money leaves first; what goes to the owners comes off the owners' part first. "Owner side" is the owners now and before, and a plain account that gave an owner more than half of its ETH when that owner ran the Safe. Money that an owner took out and paid in again keeps its outsiders' part. A Safe under the same owners that paid in doesn't count as theirs, because where its money came from isn't read. Money that an exchange's hot wallet sent straight to the Safe counts as an outsider's, because nothing names who asked for it.
''')
for a in open(sys.argv[1]).read().split():
    R=json.load(open(f'R/{a[2:10]}.json'));T=set(R['tied']);O=set(R['owners'])
    print(f"## {a}\n\nHolds ${R['prop']['held']:,} in priced tokens. Owners' share: {', '.join(f'{100*x:.1f}%' for x in(R['strict'] if 'sot' in R else [R[m]['sh'] for m in('prop','lifo','own')]))}. Former owners: {', '.join(R['former']) or 'none'}.\n\n| Account | Side | Paid in | Took out | Code, bytes |\n|---|---|--:|--:|--:|")
    for p,v in list(R['V'].items())[:30]: print(f"| `{p}` | {'owner' if p in O else 'former owner' if p in R['former'] else 'Safe under the same owners' if p in {q for _,q in R.get('same',[])} else 'owner side' if p in T else ''} | ${v[0]:,} | ${v[1]:,} | {v[2]} |")
    if R.get('passed',0)>1000: print(f"\nOf ${R['paid']:,.0f} that the owners' side paid in, ${R['passed']:,.0f} had reached the payer from other accounts within 50,400 blocks before: "+', '.join(f'`{p}` ${v:,.0f}' for p,v in R['frm'])+". That part counts as theirs in the shares above.")
    if R.get('fund'): print('\nGave an owner most of its ETH: '+'; '.join(f"`{p}` to `{x[0][0]}` ({x[0][1]} of its {x[0][2]} runs)" for p,x in R['fund'].items())+'.')
    print("\nNot the owners', by the first count: "+(', '.join(f'`{p}` ${v:,}' for p,v in (R['sot'] if 'sot' in R else R['prop']['ot'])) or 'none')+'.\n')
