---
id: fd123-6cfc4e71-rotate-signer-before-migrating
format: 2
title: FD123 mint signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Free and allow-list mints stop if the signer moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6cfc4e71928b0f4a64e4c1e454b2e7c9d8afc602'
  name: FD123
  code: verified
  code_url: https://etherscan.io/address/0x6cfc4e71928b0f4a64e4c1e454b2e7c9d8afc602#code
  copies: 1
  upgradeable: 'no'
  admin: '0x205658024d47e3681c80170690a3ec0a6c3f59b4'
value:
  usd: 3
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the mint signer with setSa1 and setSa2 before reopening a signed mint, if that signer's account
  moves to real code.
evidence_level: source
checks:
- id: free
  source: '0x6cfc4e71928b0f4a64e4c1e454b2e7c9d8afc602'
  file: contracts/FD.sol
  lines:
  - 96
  - 102
  has: 'require(_sa1 == keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", '
  says: freeMint recovers the signature over the caller's address with ECDSA and requires it to equal _sa1
  for:
  - evidence-1
  - justification
  - what
- id: allow
  source: '0x6cfc4e71928b0f4a64e4c1e454b2e7c9d8afc602'
  file: contracts/FD.sol
  lines:
  - 111
  - 118
  has: 'require(_sa2 == keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", '
  says: allowListMint recovers the signature with ECDSA and requires it to equal _sa2
  for:
  - evidence-1
  - justification
  - what
- id: setsa1
  source: '0x6cfc4e71928b0f4a64e4c1e454b2e7c9d8afc602'
  file: contracts/FD.sol
  lines:
  - 45
  - 47
  has: function setSa1(address sa1_) external onlyOwner {
  says: the owner can replace the free-mint signer
  for:
  - action
  - evidence-1
  - justification
- id: setsa2
  source: '0x6cfc4e71928b0f4a64e4c1e454b2e7c9d8afc602'
  file: contracts/FD.sol
  lines:
  - 49
  - 51
  has: function setSa2(address sa2_) external onlyOwner {
  says: the owner can replace the allow-list signer
  for:
  - action
  - evidence-1
  - justification
- id: reopen
  source: '0x6cfc4e71928b0f4a64e4c1e454b2e7c9d8afc602'
  file: contracts/FD.sol
  lines:
  - 65
  - 71
  has: _mintStatus = MintStatus.ALLOW_LIST;
  says: the owner can set the status to FREE_MINT or ALLOW_LIST again
  for:
  - what
- id: withdraw
  source: '0x6cfc4e71928b0f4a64e4c1e454b2e7c9d8afc602'
  file: contracts/FD.sol
  lines:
  - 139
  - 140
  has: payable(0x1ffe41c5d154EC5ddB86a931BC47Aa9548a6CD73).transfer(address(this).balance);
  says: the ETH held is mint proceeds that the owner withdraws to a fixed team address
  for:
  - whose
- id: sa1
  storage: '0x6cfc4e71928b0f4a64e4c1e454b2e7c9d8afc602'
  slot: '0x10'
  is: '0x000000000000000000000000cbf5438036fa10eee4b556e0c6ba94d29dd49021'
  says: _sa1 is set to 0xcbf5…9021
  for:
  - what
- id: sa2
  storage: '0x6cfc4e71928b0f4a64e4c1e454b2e7c9d8afc602'
  slot: '0x11'
  is: '0x000000000000000000000000cbf5438036fa10eee4b556e0c6ba94d29dd49021'
  says: _sa2 is the same key
  for:
  - what
- id: signercode
  code: '0xcbf5438036fa10eee4b556e0c6ba94d29dd49021'
  is: empty
  says: the signer account has no code at the block, so its signatures count today
  for:
  - what
- id: status
  call: '0x6cfc4e71928b0f4a64e4c1e454b2e7c9d8afc602'
  fn: _mintStatus()(uint8)
  is: 0
  says: minting is CLOSED at the block
  for:
  - what
- id: supply
  call: '0x6cfc4e71928b0f4a64e4c1e454b2e7c9d8afc602'
  fn: totalSupply()(uint256)
  is: 4
  says: 4 tokens are minted, far below the 5,000 cap
  for:
  - what
- id: owner
  call: '0x6cfc4e71928b0f4a64e4c1e454b2e7c9d8afc602'
  fn: owner()(address)
  is: '0x205658024d47e3681c80170690a3ec0a6c3f59b4'
  says: the owner is a set, non-zero address
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x205658024d47e3681c80170690a3ec0a6c3f59b4'
  is: empty
  says: the owner is an account without code that can send transactions
  for:
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6cfc4e71928b0f4a64e4c1e454b2e7c9d8afc602'
  is: 1644000000000000
  says: the contract holds about 0.0016 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6cfc4e71, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FD123 (verified): free and allow-list mints check ECDSA against one stored signer (slots 16/17);
    the live owner replaces it with setSa1/setSa2. Minting is closed but the owner can reopen it (dormant, not closed).
    Confirmed. PQ-17, INFORMATIONAL (re-rated from LOW). Refuter agrees.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: freeMint/allowListMint require ECDSA recover == _sa1/_sa2 (FD.sol:96-121), no ERC-1271; slots 16/17 hold a codeless key; owner can setSa1/setSa2 and reopen; status CLOSED, supply 4"
  claims: "b67a6ed1039c6a33d143b5f718d610eb76fd7683451aa87e213d6ef693864073"
related: []
---

## What happens

FD123 is an NFT whose free and allow-list mints need a signature from one stored signer key, checked with ECDSA. If that signer's account moves to real code, both mints refuse every signature; an EIP-7702 delegation keeps working. Minting is closed at the block, and the owner can reopen it.

## Evidence

- [freeMint and allowListMint](https://etherscan.io/address/0x6cfc4e71928b0f4a64e4c1e454b2e7c9d8afc602#code) recover the signature and compare it with the stored signer; setSa1 and setSa2 replace it.

## Reviewer notes

### Mechanism

freeMint (FD.sol lines 96-105) requires mint status FREE_MINT and that ECDSA recovery of the signed caller address equals _sa1; allowListMint (lines 111-121) does the same with ALLOW_LIST and _sa2. Both slots (16 and 17) hold 0xcbf5438036fa10eee4b556e0c6ba94d29dd49021, an account with no code at the block. The owner (0x205658024d47e3681c80170690a3ec0a6c3f59b4, no code, nonce 14) can replace either key with setSa1/setSa2 (lines 45-51) and set the mint status with setFreeMint/setAllowList (lines 65-71). At the block the status is CLOSED (slot 18 = 0) and 4 of 5,000 tokens exist, so the signed paths are dormant, not closed: the owner can reopen them.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch: both mints compare the ECDSA result with the stored key only (lines 100-102, 116-118).
- Ruled out: closed for good: the status is CLOSED but the live owner can call setFreeMint or setAllowList, and supply is far from the 5,000 cap.
- Ruled out: a direct path for users: the public mint (lines 123-129) is a separate paid phase, and giveaway (lines 90-94) is owner-only; neither replaces a signed free or allow-list mint.
- Ruled out: a rated issue: no gas amount is fixed in the code, and no other party holds a signature the contract re-checks later; the dossier lists no replays.
- Ruled out: unused implementation: the address is not a proxy target; it is a stand-alone contract with its own owner and supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
