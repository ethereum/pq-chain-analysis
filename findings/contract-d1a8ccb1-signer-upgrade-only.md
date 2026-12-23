---
id: contract-d1a8ccb1-signer-upgrade-only
format: 2
title: 'Signed bear mints would stop if the project''s key takes real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Collectors send the key''s signature and cannot make it vouch; no function replaces the key, only an upgrade does.'
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xd1a8ccb150601170aba92144905fdc080bec54f8"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xd1a8ccb150601170aba92144905fdc080bec54f8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x834a1b43f2b4b613dec4b329cf1bf6d966925b49"
value:
  usd: 0
  whose: 
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: 'Before opening mints here, add a function that replaces the key, or keep that account without real code.'
evidence_level: bytecode
unfixed: third-party
checks:
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for: [what, justification]
- id: facets
  call: '0xd1a8ccb150601170aba92144905fdc080bec54f8'
  data: '0x52ef6b2c'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000070f08061b442c2f56b5b0138f617776f6157bad50000000000000000000000002bd502013f6e7c979c18e858b563932bd8bbcc9c'
  says: 'the contract runs two code parts'
  for: [upgradeable, evidence-2, notes]
- id: cut
  source: '0x70f08061b442c2f56b5b0138f617776f6157bad5'
  file: contracts/facets/DiamondCutAndLoupeFacet.sol
  line: 21
  has: function diamondCut(
  says: diamondCut changes the code
  for: [upgradeable, action, notes]
- id: key
  storage: '0xd1a8ccb150601170aba92144905fdc080bec54f8'
  slot: '0x2ad3e90873cbe86f6a024e2d91b7abbabc6ce35c355c15912cb7d7df99da2362'
  is: '0x00000000000316000022b800db34f630b843700727afdb1a26f1b3cac65a5a98'
  says: the stored key is 0xdb34f630
  for: [what, evidence-1, justification, notes]
- id: key-code
  code: '0xdb34f630b843700727afdb1a26f1b3cac65a5a98'
  is: empty
  says: 'the account of the key has no code'
  for: [notes]
- id: owner
  call: '0xd1a8ccb150601170aba92144905fdc080bec54f8'
  fn: owner()(address)
  is: '0x834a1b43f2b4b613dec4b329cf1bf6d966925b49'
  says: the contract has one owner
  for: [evidence-2, action, notes]
- id: owner-code
  code: '0x834a1b43f2b4b613dec4b329cf1bf6d966925b49'
  is: empty
  says: 'the owner has no code'
  for: [notes]
- id: owner-live
  nonce: '0x834a1b43f2b4b613dec4b329cf1bf6d966925b49'
  min: 41
  says: 'the owner is an account that sends transactions'
  for: [notes]
- id: open
  call: '0xd1a8ccb150601170aba92144905fdc080bec54f8'
  data: '0x322474bb0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x834a1b43f2b4b613dec4b329cf1bf6d966925b49'
  is: 0x
  says: 'the owner can open the allowlist mint by one call'
  for: [what, evidence-2, notes]
- id: open-other
  call: '0xd1a8ccb150601170aba92144905fdc080bec54f8'
  data: '0x322474bb0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111122'
  reverts_with: 'Ownable: caller is not the owner'
  says: 'nobody else can'
  for: [notes]
- id: closed
  call: '0xd1a8ccb150601170aba92144905fdc080bec54f8'
  data: '0xdecf4e980000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000414f86c8320e3836f606d334a5053222da6e991a1bbda83bc3daba9b89d45c0df53833b10bee7f1958024d88cd7828720e86c4657932a92436202b3dd9522a26a21b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x3aee1e609ec063fe5bc0a36478dfcfdc210e5462'
  reverts_with: Mint not open
  says: 'today a mint is refused because it is not open'
  for: [what, evidence-2, notes]
- id: supply
  call: '0xd1a8ccb150601170aba92144905fdc080bec54f8'
  fn: totalSupply()(uint256)
  is: 0
  says: 'no bear has been minted here'
  for: [what, evidence-2, notes]
- id: cap
  call: '0xd1a8ccb150601170aba92144905fdc080bec54f8'
  fn: maxSupply()(uint32)
  is: 8888
  says: 'the cap is 8,888'
  for: [what, notes]
- id: allowlist-open
  call: '0xd1a8ccb150601170aba92144905fdc080bec54f8'
  fn: allowlistMintOpen()(bool)
  is: false
  says: 'the allowlist mint is closed at the block'
  for: [what, evidence-2, notes]
- id: public-open
  call: '0xd1a8ccb150601170aba92144905fdc080bec54f8'
  fn: publicMintOpen()(bool)
  is: false
  says: 'the public mint is closed at the block'
  for: [what, notes]
- id: price
  call: '0xd1a8ccb150601170aba92144905fdc080bec54f8'
  fn: mintPrice()(uint256)
  is: 0
  says: 'mints are free, so the ETH it holds is not a sale'
  for: [notes]
- id: mints
  call: '0xd1a8ccb150601170aba92144905fdc080bec54f8'
  data: '0xdecf4e980000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000414f86c8320e3836f606d334a5053222da6e991a1bbda83bc3daba9b89d45c0df53833b10bee7f1958024d88cd7828720e86c4657932a92436202b3dd9522a26a21b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x3aee1e609ec063fe5bc0a36478dfcfdc210e5462'
  override:
    '0xd1a8ccb150601170aba92144905fdc080bec54f8':
      stateDiff:
        '0x2ad3e90873cbe86f6a024e2d91b7abbabc6ce35c355c15912cb7d7df99da2364': '0x00000000000000000000010000000000006c3852cbef3e08e8df289169ede581'
  is: 0x
  says: 'with the mint open, the key''s real signature lets the collector it names mint here'
  for: [what, evidence-1, notes]
- id: other-sender
  call: '0xd1a8ccb150601170aba92144905fdc080bec54f8'
  data: '0xdecf4e980000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000414f86c8320e3836f606d334a5053222da6e991a1bbda83bc3daba9b89d45c0df53833b10bee7f1958024d88cd7828720e86c4657932a92436202b3dd9522a26a21b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111122'
  override:
    '0xd1a8ccb150601170aba92144905fdc080bec54f8':
      stateDiff:
        '0x2ad3e90873cbe86f6a024e2d91b7abbabc6ce35c355c15912cb7d7df99da2364': '0x00000000000000000000010000000000006c3852cbef3e08e8df289169ede581'
  reverts_with: Invalid signature
  says: 'the same signature sent by another account is refused'
  for: [evidence-1, notes]
- id: changed
  call: '0xd1a8ccb150601170aba92144905fdc080bec54f8'
  data: '0xdecf4e980000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000414f86c8320e3836f606d334a5053222da6e991a1bbda83bc3daba9b89d45c0d053833b10bee7f1958024d88cd7828720e86c4657932a92436202b3dd9522a26a21b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x3aee1e609ec063fe5bc0a36478dfcfdc210e5462'
  override:
    '0xd1a8ccb150601170aba92144905fdc080bec54f8':
      stateDiff:
        '0x2ad3e90873cbe86f6a024e2d91b7abbabc6ce35c355c15912cb7d7df99da2364': '0x00000000000000000000010000000000006c3852cbef3e08e8df289169ede581'
  reverts_with: 'ECDSA: invalid signature'
  says: 'with one digit of the signature changed it is refused'
  for: [what, evidence-1, justification, notes]
- id: no-1271
  bytecode: '0x2bd502013f6e7c979c18e858b563932bd8bbcc9c'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer for an ERC-1271 answer
  for: [justification, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a367-4ce7-70b8-b63a-8c3a18ad84d3, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: With the mint open by a storage override, the key's real signature mints; another sender or one altered digit reverts; the owner can open the mint, and only diamondCut changes the key."
  claims: "fa03811eb1e6aa9a0bb7cf68f6c9fc59032c5e1a9751b79247d54f2686c69e57"
related:
- buddabearsdiamond-de3f1f20-signer-upgrade-only
---

## What happens

This is the first Budda Bears contract. Collectors mint here with a permission signed by one project key. If that key's account takes real code, every permission is refused. Mints are closed and none was made; the owner can open them by one call. No function replaces the key, only an upgrade does.

## Evidence

- [The mint](https://etherscan.io/address/0x2bd502013f6e7c979c18e858b563932bd8bbcc9c#code), run with mints open, accepts the key's signature from the collector it names, and refuses it from another sender or with one digit changed.
- [The owner](https://etherscan.io/address/0x834a1b43f2b4b613dec4b329cf1bf6d966925b49) can open the mint by one call. Neither of the contract's two code parts has a function that replaces the key.

## Reviewer notes

### Mechanism

The diamond has the code of buddabearsdiamond-de3f1f20 except for the metadata hash, and the same owner and key. It runs an older mint facet, 0x2bd50201, with no verified source. allowlistMint and mint recover the signer of (msg.sender, quantity) and compare it with the key in slot +7 of the app storage, as the newer facet's source shows. Three functions of the old facet write that slot (the reveal flag, the supply cap, the team cap); each keeps the key's 20 bytes. The project signs and the collector sends, so the collector can't make the key's account vouch. diamondCut, the owner's upgrade, is the only way to change the key.

State: dormant. The supply is 0 of 8,888; the owner can open the mint by one call.

### Checks

- eth_getCode at block 26,660,000: 2,672 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- owner() at block 26,660,000: 0x834a1b43f2b4b613dec4b329cf1bf6d966925b49
- Sourcify and Etherscan for 0xd1a8ccb150601170aba92144905fdc080bec54f8: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- All 50 functions were listed from the contract and named from public signature lists; in the old facet's bytecode the key's slot (+7) is written only by setReveal, setMaxSupply and setMaxMintsTeam, each masking around the key's 20 bytes; its mint and allowlistMint recover the signer of (msg.sender, quantity) against that key.
- The signature is the one the newer contract's card cites. It names only the collector and the amount, so it works here too.
- initialize() is refused: already initialized.
- The owner added the old facet in block 15,762,682, four blocks after creation; Xatu's traces show no other call to it.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4853: #4793 had set this contract aside as replaced by a newer one. The lead's ruling on #4844: that nothing has called an address is no reason to leave it out.
- 2026-12-23: confirmed for #4857: with the allowlist mint open by a storage override, the key's real signature mints here; the owner can open the mint and only diamondCut changes the key.
