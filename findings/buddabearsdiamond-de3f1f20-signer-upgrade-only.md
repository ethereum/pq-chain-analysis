---
id: buddabearsdiamond-de3f1f20-signer-upgrade-only
format: 2
title: 'Signed Budda Bears mints stop if the project''s key takes real code'
status: confirmed
severity: 'INFORMATIONAL'
justification: 'Collectors send the key''s signature and cannot make it vouch; no function replaces the key, only an upgrade does.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xde3f1f2083f826bc3f7f2f96e7e6b321294374b7"
  name: "BuddaBearsDiamond"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xde3f1f2083f826bc3f7f2f96e7e6b321294374b7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x834a1b43f2b4b613dec4b329cf1bf6d966925b49"
value:
  usd: 27
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: 'Before more bears are released, add a function that replaces the key, or keep that account without real code.'
evidence_level: source
checks:
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - what
  - justification
  - action
- id: gate
  source: '0xbf4f33e963dc8ee88dfb1a87da594da5723e51fc'
  file: contracts/facets/ERC721AFacet.sol
  line: 269
  has: keccak256(abi.encodePacked(msg.sender, quantity)).toEthSignedMessageHash().recover(signature) ==
  says: a mint needs a signature over the caller and the amount
  for:
  - what
  - evidence-1
  - justification
  - action
  - notes
- id: set-once
  source: '0xde3f1f2083f826bc3f7f2f96e7e6b321294374b7'
  file: contracts/BuddaBearsDiamond.sol
  line: 23
  has: _as.signingAddress = signingAddress;
  says: the constructor is the only place that writes the key
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: cut
  source: '0x70f08061b442c2f56b5b0138f617776f6157bad5'
  file: contracts/facets/DiamondCutAndLoupeFacet.sol
  line: 21
  has: function diamondCut(
  says: diamondCut changes the code
  for:
  - upgradeable
  - action
  - notes
- id: facets
  call: '0xde3f1f2083f826bc3f7f2f96e7e6b321294374b7'
  data: '0x52ef6b2c'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000400000000000000000000000070f08061b442c2f56b5b0138f617776f6157bad500000000000000000000000020ce97fa40a1acbb3dd12ecd1b5613f70d4af3260000000000000000000000009dd68886bc4c0617410d39fff07806bbbea2db0b000000000000000000000000bf4f33e963dc8ee88dfb1a87da594da5723e51fc'
  says: the contract runs four facets
  for:
  - upgradeable
  - evidence-2
  - notes
- id: key
  storage: '0xde3f1f2083f826bc3f7f2f96e7e6b321294374b7'
  slot: '0x2ad3e90873cbe86f6a024e2d91b7abbabc6ce35c355c15912cb7d7df99da2362'
  is: '0x00000000000316000022b801db34f630b843700727afdb1a26f1b3cac65a5a98'
  says: the stored key is 0xdb34f630, and the cap in the same slot is 8,888
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: key-code
  code: '0xdb34f630b843700727afdb1a26f1b3cac65a5a98'
  is: empty
  says: the key's account has no code
  for:
  - notes
- id: owner
  call: '0xde3f1f2083f826bc3f7f2f96e7e6b321294374b7'
  fn: owner()(address)
  is: '0x834a1b43f2b4b613dec4b329cf1bf6d966925b49'
  says: the contract has one owner
  for:
  - evidence-2
  - action
  - notes
- id: owner-code
  code: '0x834a1b43f2b4b613dec4b329cf1bf6d966925b49'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: sample
  tx: '0x6b1c95cd73375e1528a3f81fbfac521cef5b4e08f313abfce8e76edbb786e017'
  to: '0xde3f1f2083f826bc3f7f2f96e7e6b321294374b7'
  ok: true
  says: a collector minted with a signed allowance
  for:
  - notes
- id: passes
  call: '0xde3f1f2083f826bc3f7f2f96e7e6b321294374b7'
  data: '0xdecf4e980000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000414f86c8320e3836f606d334a5053222da6e991a1bbda83bc3daba9b89d45c0df53833b10bee7f1958024d88cd7828720e86c4657932a92436202b3dd9522a26a21b00000000000000000000000000000000000000000000000000000000000000'
  at: 15769979
  from: '0x3aee1e609ec063fe5bc0a36478dfcfdc210e5462'
  is: 0x
  says: one block before it was mined, that call passes for the collector it names
  for:
  - evidence-1
  - notes
- id: other-sender
  call: '0xde3f1f2083f826bc3f7f2f96e7e6b321294374b7'
  data: '0xdecf4e980000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000414f86c8320e3836f606d334a5053222da6e991a1bbda83bc3daba9b89d45c0df53833b10bee7f1958024d88cd7828720e86c4657932a92436202b3dd9522a26a21b00000000000000000000000000000000000000000000000000000000000000'
  at: 15769979
  from: '0x1111111111111111111111111111111111111122'
  reverts_with: Invalid signature
  says: the same signature sent by another account is refused
  for:
  - evidence-1
  - notes
- id: open
  call: '0xde3f1f2083f826bc3f7f2f96e7e6b321294374b7'
  fn: allowlistMintOpen()(bool)
  is: true
  says: the allowlist mint is switched on
  for:
  - notes
- id: sold-out
  call: '0xde3f1f2083f826bc3f7f2f96e7e6b321294374b7'
  data: '0xdecf4e98000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111122'
  reverts_with: No more mints
  says: today a mint is refused because the cap is reached
  for:
  - what
  - evidence-3
  - notes
- id: raise
  call: '0xde3f1f2083f826bc3f7f2f96e7e6b321294374b7'
  data: '0xf9da32240000000000000000000000000000000000000000000000000000000000002328'
  from: '0x834a1b43f2b4b613dec4b329cf1bf6d966925b49'
  is: 0x
  says: the owner can raise the cap
  for:
  - what
  - evidence-3
  - notes
- id: raise-other
  call: '0xde3f1f2083f826bc3f7f2f96e7e6b321294374b7'
  data: '0xf9da32240000000000000000000000000000000000000000000000000000000000002328'
  from: '0x1111111111111111111111111111111111111122'
  reverts_with: caller is not the owner
  says: nobody else can
  for:
  - notes
- id: raised
  call: '0xde3f1f2083f826bc3f7f2f96e7e6b321294374b7'
  data: '0xdecf4e98000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111122'
  override:
    '0xde3f1f2083f826bc3f7f2f96e7e6b321294374b7':
      stateDiff:
        '0x2ad3e90873cbe86f6a024e2d91b7abbabc6ce35c355c15912cb7d7df99da2362': '0x000000000003160000232801db34f630b843700727afdb1a26f1b3cac65a5a98'
  reverts_with: 'ECDSA: invalid signature'
  says: with the cap raised, the signature check decides again
  for:
  - what
  - evidence-3
  - notes
- id: no-1271
  bytecode: '0xbf4f33e963dc8ee88dfb1a87da594da5723e51fc'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer for an ERC-1271 answer
  for:
  - justification
  - notes
- id: stray
  call: '0xde3f1f2083f826bc3f7f2f96e7e6b321294374b7'
  fn: mintPrice()(uint256)
  is: 0
  says: mints are free, so the ETH it holds is not a sale
  for:
  - whose
  - notes
sources:
- study: ecrecover-caller-census
  who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a210-1198-7541-ba70-cc7e24b3f636, Amazon Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The mint path is collector-sent and key-only: only the constructor writes the key, the owner can raise the cap, and Xatu shows no mint call from the key or owner."
  claims: "456555e91914f0751dfefd9be21965e1b4658aa21f99b8e2f262898c2b062c71"
related: []
---

## What happens

Collectors mint Budda Bears with a permission signed by one project key. If that key's account takes real code, every permission is refused. All 8,888 bears are minted today, so nothing stops now; it matters if the owner raises the limit. No function replaces the key, only an upgrade does.

## Evidence

- [Both mint functions](https://etherscan.io/address/0xbf4f33e963dc8ee88dfb1a87da594da5723e51fc#code) accept only a signature by the stored key over the collector's address and the amount.
- [The key](https://etherscan.io/address/0xdb34f630b843700727afdb1a26f1b3cac65a5a98) was set when the contract was created. Its four code parts have no function to change it; [the owner](https://etherscan.io/address/0x834a1b43f2b4b613dec4b329cf1bf6d966925b49) can add one.
- [The contract](https://etherscan.io/address/0xde3f1f2083f826bc3f7f2f96e7e6b321294374b7#code) refuses a mint today because the limit of 8,888 is reached. The owner can raise it, and then the signature decides again.

## Reviewer notes

### Mechanism

BuddaBearsDiamond runs four facets. allowlistMint and mint, in 0xbf4f33e9, recover the signer of (msg.sender, quantity) and compare it with signingAddress, slot +7 of the diamond's app storage. Only the constructor writes it. The four facets' sources only read it, and diamondCut, the owner's upgrade, is the only way to change it. The project signs and the collector sends, so the collector can't make the key's account vouch. mintTeam lets the owner mint without a signature, within the team's own limit, which is used up. The path is dormant: allowlistMint is open, but the supply limit is reached. setMaxSupply(uint32), which only the owner can call, reopens it. Everything a holder does (transfer, stake, unstake) needs no signature.

### Checks

- eth_getCode at block 26,660,000: 2,672 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,660,000: 0x834a1b43f2b4b613dec4b329cf1bf6d966925b49
- Sourcify for 0xde3f1f2083f826bc3f7f2f96e7e6b321294374b7: verified, name BuddaBearsDiamond
- value at block 26,660,000: 0.02 ETH + 0 priced tokens = $27
- The last allowlist mint (block 15,769,980) was called again one block earlier: it passes for the collector and fails for another sender.
- Four facets and all 61 of their functions were listed from the contract; the verified source of each was searched for the key.
- The 0.018 ETH the contract holds came in one plain transfer from an outside account at block 15,769,841; no listed function pays it out.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4779: read from the census item code-55903abd2138, left unsure there; filed as dormant.
