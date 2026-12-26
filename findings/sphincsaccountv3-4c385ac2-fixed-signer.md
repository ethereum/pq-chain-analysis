---
id: sphincsaccountv3-4c385ac2-fixed-signer
format: 2
title: Post-quantum wallet locks if its ECDSA owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code; nothing can replace that key, and no other path moves
  the ETH.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: '0x4c385ac2956f040b23e734aa49d39332b34a8f21'
  name: SphincsAccountV3
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4c385ac2956f040b23e734aa49d39332b34a8f21#code
  proxy_of: '0xc982e8f0d5160a8d7f6c1b43731e31eb5e4baa52'
  copies: 4
  family: '0xdec2a34bf76190c5aa5a0d20df1aa9732594bc6174bfece0ea681aa9954bec6b'
  upgradeable: 'no'
  admin: none
value:
  usd: 7
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Move the wallet's funds out with a signed operation before the owner's account takes real code.
evidence_level: source
unfixed: no-vouch
checks:
- id: hybrid
  source: '0xc982e8f0d5160a8d7f6c1b43731e31eb5e4baa52'
  file: src/SphincsAccountV3.sol
  lines:
  - 132
  - 135
  has: if (error != ECDSA.RecoverError.NoError || recovered != owner()) return false;
  says: an operation needs the stored owner by ECDSA first, then the post-quantum signature
  for:
  - what
  - evidence-1
  - justification
- id: owner-key
  call: '0x4c385ac2956f040b23e734aa49d39332b34a8f21'
  data: '0x19822f7c0000000000000000000000000000000000000000000000000000000000000060111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000004c385ac2956f040b23e734aa49d39332b34a8f21000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000004119786121adeb9eaa375f7dff8ac12640096584ff84a68aabcd6ee113d61aa845276a9233d8b80423b3b3dfde359a2826a65c4169939362dec5734f635a5d54721b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000640101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010100000000000000000000000000000000000000000000000000000000'
  from: '0x433709009b8330fda32311df1c2afa402ed8d009'
  override:
    '0x4c385ac2956f040b23e734aa49d39332b34a8f21':
      stateDiff:
        '0x83cf878f1ca94a4718737b47f6b70eef4d1db5ea15cd51c31b2fc5a161e7bd00': '0x000000000000000000000000da666c2e1fef1e295ba5a316765d270870b27ce2'
    '0xb14db314fd419e384b78044fa97772dd81e7cade':
      code: '0x60015f5260205ff3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: with the post-quantum check answering yes, a test key signs an operation once it is the stored owner
  for:
  - what
  - evidence-1
- id: other-key
  call: '0x4c385ac2956f040b23e734aa49d39332b34a8f21'
  data: '0x19822f7c0000000000000000000000000000000000000000000000000000000000000060111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000004c385ac2956f040b23e734aa49d39332b34a8f21000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000004119786121adeb9eaa375f7dff8ac12640096584ff84a68aabcd6ee113d61aa845276a9233d8b80423b3b3dfde359a2826a65c4169939362dec5734f635a5d54721b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000640101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010100000000000000000000000000000000000000000000000000000000'
  from: '0x433709009b8330fda32311df1c2afa402ed8d009'
  override:
    '0xb14db314fd419e384b78044fa97772dd81e7cade':
      code: '0x60015f5260205ff3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the same operation fails with the real owner stored, so the ECDSA half is needed
  for:
  - what
  - evidence-1
- id: owner
  call: '0x4c385ac2956f040b23e734aa49d39332b34a8f21'
  fn: owner()(address)
  is: '0x3eac824af6a00cf42600e959f0354fa925eac619'
  says: the stored owner
  for:
  - what
  - notes
- id: owner-code
  code: '0x3eac824af6a00cf42600e959f0354fa925eac619'
  is: empty
  says: the owner has no code at the block
  for:
  - what
- id: entrypoint
  call: '0x4c385ac2956f040b23e734aa49d39332b34a8f21'
  fn: entryPoint()(address)
  is: '0x433709009b8330fda32311df1c2afa402ed8d009'
  says: the account trusts EntryPoint v0.9
  for:
  - what
  - evidence-2
- id: handleops-refused
  call: '0x433709009b8330fda32311df1c2afa402ed8d009'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  reverts_with: '0xab143c06'
  says: EntryPoint v0.9 refuses a bundle sent by a caller with code (Multicall3)
  for:
  - what
  - justification
- id: handleops-plain
  call: '0x433709009b8330fda32311df1c2afa402ed8d009'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: the same bundle from an account without code runs
  for:
  - notes
- id: execute-gate
  source: '0xc982e8f0d5160a8d7f6c1b43731e31eb5e4baa52'
  file: src/SphincsAccountV3.sol
  lines:
  - 82
  - 84
  has: if (msg.sender != address(_entryPoint)) revert NotEntryPoint();
  says: only the EntryPoint can make the account act
  for:
  - what
  - evidence-2
  - justification
- id: owner-direct
  call: '0x4c385ac2956f040b23e734aa49d39332b34a8f21'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3eac824af6a00cf42600e959f0354fa925eac619'
  reverts_with: '0xd663742a'
  says: a direct execute call from the owner is refused
  for:
  - evidence-2
  - justification
- id: init-once
  source: '0xc982e8f0d5160a8d7f6c1b43731e31eb5e4baa52'
  file: src/SphincsAccountV3.sol
  lines:
  - 53
  - 60
  has: function initialize(address owner_, bytes32 pkSeed_, bytes32 pkRoot_) external initializer {
  says: the owner is written only by initialize, which runs once
  for:
  - justification
  - evidence-3
  - action
- id: init-again
  call: '0x4c385ac2956f040b23e734aa49d39332b34a8f21'
  data: '0x85f812c3000000000000000000000000000000000000000000000000000000000000dead01010101010101010101010101010101000000000000000000000000000000000101010101010101010101010101010100000000000000000000000000000000'
  from: '0x3eac824af6a00cf42600e959f0354fa925eac619'
  reverts_with: '0xf92ee8a9'
  says: initialize refuses to run again
  for:
  - justification
  - evidence-3
- id: beacon-slot
  storage: '0x4c385ac2956f040b23e734aa49d39332b34a8f21'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: '0x0000000000000000000000007ceb7e49a8a82597dd246aaa14720e3c78ddaabe'
  says: the account runs the code its beacon names
  for:
  - upgradeable
  - notes
- id: beacon-owner
  call: '0x7ceb7e49a8a82597dd246aaa14720e3c78ddaabe'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the beacon has no owner, so nobody can change the code
  for:
  - upgradeable
  - admin
  - evidence-3
  - justification
- id: beacon-gate
  call: '0x7ceb7e49a8a82597dd246aaa14720e3c78ddaabe'
  data: '0x3659cfe6000000000000000000000000c982e8f0d5160a8d7f6c1b43731e31eb5e4baa52'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7'
  says: an upgrade of the beacon is refused to anyone else
  for:
  - upgradeable
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4c385ac2956f040b23e734aa49d39332b34a8f21'
  is: '3959980983315748'
  says: the account holds its user's ETH
  for:
  - whose
  - what
- id: used
  tx: '0x302451a30b010702821d7889579157abfdadcfaf7c9822b832c2e90d8d53ae10'
  to: '0x433709009b8330fda32311df1c2afa402ed8d009'
  ok: true
  says: an operation of this account went through EntryPoint v0.9
  for:
  - evidence-2
sources:
- who: parithosh:01a257b2-46d3 (Claude)
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a6f0-05e7-71fa-81ca-a0f92f2499c8, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _isValidHybrid requires ECDSA to recover the owner (SphincsAccountV3.sol); owner set only by initialize, beacon owner zero; execute only from v0.9, which refuses a caller with code."
  claims: "a17abe306239a8924e0da733133d8a7100b1996ada0d95474a24199dda795a03"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "a17abe306239a8924e0da733133d8a7100b1996ada0d95474a24199dda795a03"
related: []
---

## What happens

This wallet runs an operation only with two signatures: its owner's ECDSA key and a post-quantum key. If the owner's account takes real code, the ECDSA half fails and the ETH stays: EntryPoint v0.9 refuses a sender with code, so the owner's wallet can't send the operation and vouch first.

## Evidence

- The [verified source](https://etherscan.io/address/0xc982e8f0d5160a8d7f6c1b43731e31eb5e4baa52#code) returns false unless ECDSA recovers the stored owner, before it checks the post-quantum signature.
- Only the EntryPoint can make the [wallet](https://etherscan.io/address/0x4c385ac2956f040b23e734aa49d39332b34a8f21#code) act; [its operations](https://etherscan.io/tx/0x302451a30b010702821d7889579157abfdadcfaf7c9822b832c2e90d8d53ae10) go through v0.9.
- The owner is set once, and the [beacon](https://etherscan.io/address/0x7ceb7e49a8a82597dd246aaa14720e3c78ddaabe#code) that names the wallet's code has no owner, so neither can change.

## Reviewer notes

### Mechanism

A 291-byte beacon proxy runs SphincsAccountV3 (0xc982e8f0d5160a8d7f6c1b43731e31eb5e4baa52); its ERC-7201 storage name is `qrypto.storage.SphincsAccountV3`. validateUserOp and isValidSignature call _isValidHybrid (lines 130-142): ECDSA.tryRecover over the raw hash must give the stored owner, then the verifier 0xb14db314 checks a hash-based (C13) signature under pkSeed and pkRoot. _requireForExecute (82-84) admits only the EntryPoint. The owner and both post-quantum keys are written by initialize alone. Under EIP-8151 an owner with real code recovers nothing unless its own code vouched earlier in the transaction; v0.9 handleOps refuses a sender with code, so the owner's wallet cannot run first and send. An EIP-7702 delegation still recovers.

### Checks

- eth_getCode at block 26,690,000: 291 bytes
- EIP-1967 beacon slot at block 26,690,000: beacon 0x7ceb7e49a8a82597dd246aaa14720e3c78ddaabe, implementation() 0xc982e8f0d5160a8d7f6c1b43731e31eb5e4baa52
- owner() of the beacon at block 26,690,000: no answer
- Sourcify and Etherscan for 0x4c385ac2956f040b23e734aa49d39332b34a8f21: not verified
- Sourcify for 0xc982e8f0d5160a8d7f6c1b43731e31eb5e4baa52: verified, name SphincsAccountV3
- value at block 26,690,000: 0.00 ETH + 1 priced token = $7
- Ruled out: an ERC-1271 path for the owner: _isValidHybrid never asks the owner's account.
- A side door for some tokens: a token whose permit asks the account by ERC-1271 can be moved by a permit the owner's wallet sends after vouching. ETH and tokens without such a permit have none.
- Copies: XATU lists four accounts with this beacon proxy code up to block 26,690,000, all from factory 0x8fc835c0; at the block each names beacon 0x7ceb7e49: this one, 0x880c1fc42c2e00026ccb7dee5318986f972abc50, 0x12abddb57fd22d7b67446423f3b7aedc019c2fed and 0xd94d3570f0d7c33e1c471da442a6706e360cfe74, each with its own owner.
- The team stays not established: the source names no author or site, and qrypto in the storage name is a lead for outreach only. The finding does not rest on it.

### History

- 2026-12-24: found in the list of accounts on EntryPoint v0.9 (#5022).
- 2026-12-24: confirmed (#5054); copies 1 to 4; the team question closed.
- 2026-12-25: re-read under R3/R4, the owner, 2026-12-25: only the holder loses; stays INFORMATIONAL.

