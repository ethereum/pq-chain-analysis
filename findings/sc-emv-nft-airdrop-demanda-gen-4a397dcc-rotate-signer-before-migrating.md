---
id: sc-emv-nft-airdrop-demanda-gen-4a397dcc-rotate-signer-before-migrating
format: 2
title: Signed call checks its signature against one stored signer account
status: candidate
severity: INFORMATIONAL
justification: The stored signer has no code and sent nothing; a setter call from the address in slot 4 does not
  revert.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4a397dccac2e3f544cae898f4a426b0252efc573'
  name: SC_EMV_NFT_Airdrop_Demanda_Gen
  code: verified
  code_url: https://etherscan.io/address/0x4a397dccac2e3f544cae898f4a426b0252efc573#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the signer through ponerClavePublicaDelBot before its account takes real code.
evidence_level: bytecode
checks:
- id: sel
  selector: '0x4a397dccac2e3f544cae898f4a426b0252efc573'
  fn: claimAirdropSft(address,uint64,bytes)
  says: the code has a function with selector 0x9bd02634
  for:
  - what
- id: selset
  selector: '0x4a397dccac2e3f544cae898f4a426b0252efc573'
  fn: ponerClavePublicaDelBot(address)
  says: the code has a function with selector 0x906e6cc8
  for:
  - notes
- id: paused
  call: '0x4a397dccac2e3f544cae898f4a426b0252efc573'
  data: '0xb187bd26'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a read with selector 0xb187bd26 returns 1 at the block
  for:
  - what
- id: refuses
  call: '0x4a397dccac2e3f544cae898f4a426b0252efc573'
  data: '0x9bd026340000000000000000000000004a397dccac2e3f544cae898f4a426b0252efc573000000000000000000000000000000000000000000000000000001a1ec84a7580000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000004185c6fd6475dd363b277fbae5fe9f9830292cd4746c636f69b4b0cc8d60710bf117bbcc316f8297f1011fb180010feb943332b84981173a07ec020b655468bf511b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Contrato pausado
  says: at the block the function with selector 0x9bd02634 reverts with the text Contrato pausado
  for:
  - what
- id: own
  call: '0x4a397dccac2e3f544cae898f4a426b0252efc573'
  data: '0x9bd026340000000000000000000000004a397dccac2e3f544cae898f4a426b0252efc573000000000000000000000000000000000000000000000000000001a1ec84a7580000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000004185c6fd6475dd363b277fbae5fe9f9830292cd4746c636f69b4b0cc8d60710bf117bbcc316f8297f1011fb180010feb943332b84981173a07ec020b655468bf511b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x4a397dccac2e3f544cae898f4a426b0252efc573':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x4019f81f8b8dc5c04f6be4eea6df61ed521ee34f2a95c86541b3f2f797bbadc0': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x000000000000000000000000ae14825c944c67577f7c1d40e3197c8640849195'
  reverts_with: Sin stock de airdrop
  says: 'with slot 6 set to a throwaway key''s address, its signature passes the check; the call reverts later:
    Sin stock de airdrop'
  for:
  - evidence-1
  - what
- id: other
  call: '0x4a397dccac2e3f544cae898f4a426b0252efc573'
  data: '0x9bd026340000000000000000000000004a397dccac2e3f544cae898f4a426b0252efc573000000000000000000000000000000000000000000000000000001a1ec84a75800000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041a044210543414e69563062f34889a8582f3585fa927e3ae35e6b5477d85715bc17a4fb143ce23d589e74bc37c4fa68e37fc2bc022b42000446116066f65d70e81c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x4a397dccac2e3f544cae898f4a426b0252efc573':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x4019f81f8b8dc5c04f6be4eea6df61ed521ee34f2a95c86541b3f2f797bbadc0': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x000000000000000000000000ae14825c944c67577f7c1d40e3197c8640849195'
  reverts_with: Firma invalida
  says: the same call signed by a different throwaway key reverts with the text Firma invalida
  for:
  - evidence-1
  - what
- id: slot6
  storage: '0x4a397dccac2e3f544cae898f4a426b0252efc573'
  slot: '0x6'
  is: '0xeb9a85b1163c77401f3ee2c3b33a1dfdd341b203'
  says: slot 6 holds the address 0xeb9a85b1163c77401f3ee2c3b33a1dfdd341b203
  for:
  - justification
- id: signercode
  code: '0xeb9a85b1163c77401f3ee2c3b33a1dfdd341b203'
  is: empty
  says: that account has no code at the block
  for:
  - justification
- id: signernonce
  nonce: '0xeb9a85b1163c77401f3ee2c3b33a1dfdd341b203'
  is: 0
  says: that account has sent no transaction at the block
  for:
  - justification
- id: slot4
  storage: '0x4a397dccac2e3f544cae898f4a426b0252efc573'
  slot: '0x4'
  is: '0xa3f753bafa1f7f3de5ae845d6a2053369b7a35bd'
  says: slot 4 holds the address 0xa3f753bafa1f7f3de5ae845d6a2053369b7a35bd
  for:
  - notes
- id: setstranger
  call: '0x4a397dccac2e3f544cae898f4a426b0252efc573'
  data: '0x906e6cc80000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: Solo owner
  says: a call to the function with selector 0x906e6cc8 from an unrelated address reverts with the text Solo owner
  for:
  - action
  - what
- id: setowner
  call: '0x4a397dccac2e3f544cae898f4a426b0252efc573'
  data: '0x906e6cc80000000000000000000000000000000000000000000000000000000000000001'
  from: '0xa3f753bafa1f7f3de5ae845d6a2053369b7a35bd'
  is: 0x
  says: the same call from the address in slot 4 does not revert
  for:
  - action
  - justification
  - what
- id: name
  source: '0x4a397dccac2e3f544cae898f4a426b0252efc573'
  file: src/SC_EMV_NFT_Airdrop_Demanda_Gen.sol
  line: 28
  has: contract SC_EMV_NFT_Airdrop_Demanda_Gen is ERC1155, ReentrancyGuard {
  says: the verified source declares this contract name
  for:
  - name
- id: slot5
  storage: '0x4a397dccac2e3f544cae898f4a426b0252efc573'
  slot: '0x5'
  is: '0x0000000000000000000000010000000000000000000000000000000000000000'
  says: slot 5 holds 0x...01 followed by 40 zeros at the block
  for:
  - what
- id: pause0
  call: '0x4a397dccac2e3f544cae898f4a426b0252efc573'
  data: '0xb187bd26'
  override:
    '0x4a397dccac2e3f544cae898f4a426b0252efc573':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: with slot 5 set to zero the read with selector 0xb187bd26 returns 0
  for:
  - what
- id: sethead
  source: '0x4a397dccac2e3f544cae898f4a426b0252efc573'
  file: src/SC_EMV_NFT_Airdrop_Demanda_Gen.sol
  line: 210
  has: function ponerClavePublicaDelBot(address bot) external {
  says: the setter's header line
  for:
  - action
  - what
- id: setassign
  source: '0x4a397dccac2e3f544cae898f4a426b0252efc573'
  file: src/SC_EMV_NFT_Airdrop_Demanda_Gen.sol
  line: 214
  has: _botAddress = bot;
  says: the setter assigns the signer variable
  for:
  - action
  - what
- id: ownercode
  code: '0xa3f753bafa1f7f3de5ae845d6a2053369b7a35bd'
  is: empty
  says: the account in slot 4 has no code at the block
  for:
  - action
  - what
- id: ownernonce
  nonce: '0xa3f753bafa1f7f3de5ae845d6a2053369b7a35bd'
  min: 1
  says: the account in slot 4 has sent transactions
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x4a397dcc, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The stored signer has no code and sent nothing; a setter call from the address
    in slot 4 does not revert. (candidate); the refuter was agree, with no objections.'
- who: "reader-92"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own/other pair shows slot 6 is the signer compared; slot6/signercode/signernonce, setstranger/setowner (Solo owner), setassign (_botAddress = bot) and paused/refuses back every sentence."
  claims: "1ecd679af85656155078ef46d742fe3f057c1d68690e1d129d05db797e3f8731"
related: []
---

## What happens

A signed call checks its signature against the address in one storage slot. It reverts with a pause text at the block; own and other calls also override slot 5. Its setter ponerClavePublicaDelBot assigns the signer; the account in slot 4 can call it, a stranger cannot.

## Evidence

- [Contract code](https://etherscan.io/address/0x4a397dccac2e3f544cae898f4a426b0252efc573#code): with slot 6 set to a throwaway key's address, that key's signature passes the signature check.

## Reviewer notes

### Mechanism

own and other differ only in the signature: with the same slot values (slot 6 = a throwaway key's address) the signature by that key passes the signature check and the other key's fails (own, other). slot6 reads the stored value; setstranger and setowner show who can call the function with selector 0x906e6cc8.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a pause: refuses shows the call reverts at the block with a pause text; own overrides three slots to pass the earlier guards, so the signed path is paused at the block, not closed by anything these checks show.

### Questions

- Who holds the key of the account in slot 6, and what the setter writes, are not shown by a call; other signed entries of the code were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
