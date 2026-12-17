---
id: happybearisland-109b42fc-signed-shortcut-lost
format: 2
title: Happy Bear Island users lose signed relays after taking real code
status: confirmed
severity: INFORMATIONAL
justification: Users lose signed relays if their accounts take real code; direct approvals remain available.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x109b42fc288999dc20d74e68e14b80e9454ab889'
  name: HappyBearIsland
  code: verified
  code_url: https://etherscan.io/address/0x109b42fc288999dc20d74e68e14b80e9454ab889#code
  copies: 1
  upgradeable: 'no'
  admin: '0x77edb6ec141274e272623f44034bce7f03c314e8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users to switch to direct calls before moving their accounts to real code.
evidence_level: source
checks:
- id: recover
  source: '0x109b42fc288999dc20d74e68e14b80e9454ab889'
  file: /contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 89
  - 105
  has: ecrecover(
  says: verification matches the nonzero user against ECDSA recovery with no contract-signature alternative
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x109b42fc288999dc20d74e68e14b80e9454ab889'
  file: /contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 33
  - 67
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: a successful signature check increments the nonce and self-calls the requested function with the user appended
  for:
  - evidence-1
  - justification
  - what
- id: context
  source: '0x109b42fc288999dc20d74e68e14b80e9454ab889'
  file: /contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 6
  - 25
  has: sender = payable(msg.sender);
  says: direct callers retain their identity while self-calls use the appended user
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender
  source: '0x109b42fc288999dc20d74e68e14b80e9454ab889'
  file: /contracts/ERC721Tradable.sol
  lines:
  - 91
  - 98
  has: return ContextMixin.msgSender();
  says: the NFT uses the relay-aware caller identity
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approval
  source: '0x109b42fc288999dc20d74e68e14b80e9454ab889'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  lines:
  - 134
  - 139
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: users directly set their own operator approvals without a signature or external guard
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x109b42fc288999dc20d74e68e14b80e9454ab889'
  fn: totalSupply()(uint256)
  is: 1
  says: this deployment has one issued NFT
  for:
  - notes
- id: holder
  call: '0x109b42fc288999dc20d74e68e14b80e9454ab889'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0x77edb6ec141274e272623f44034bce7f03c314e8'
  says: token 1 has this holder
  for:
  - notes
- id: holder-code
  code: '0x77edb6ec141274e272623f44034bce7f03c314e8'
  is: empty
  says: the current holder does not have real code
  for:
  - notes
- id: domain
  call: '0x109b42fc288999dc20d74e68e14b80e9454ab889'
  fn: getDomainSeperator()(bytes32)
  is: '0x30eb344186f83f233ce527f0d98c6f5cfce5784e85d23c9c0b819d82e1fc5d6d'
  says: the deployment returns its signing domain
  for:
  - notes
- id: direct
  call: '0x109b42fc288999dc20d74e68e14b80e9454ab889'
  from: '0x77edb6ec141274e272623f44034bce7f03c314e8'
  data: '0xa22cb46500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: a direct operator-approval revocation by the current holder succeeds in a read-only call
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-109b42fc, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Happy Bear Island accepts signed relays for NFT approvals and direct calls using the same user
    identity and approval mapping. INFORMATIONAL PQ-19 applies when a user migrates to real code; direct approvals
    remain available. The reader accepted source and pinned-state checks, including the direct approval call, without
    changing claims.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified relay recovery gates the self-call, while direct approval uses the same user identity and mapping; pinned reads confirm issued supply and successful direct approval."
  claims: "0c483038176a50128146208ab1b307611d832d5a563030493782b8123067c45e"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified relay recovery gates the self-call, while direct approval uses the same user identity and mapping; pinned reads confirm issued supply and successful direct approval."
  claims: "0c483038176a50128146208ab1b307611d832d5a563030493782b8123067c45e"
related: []
---

## What happens

Happy Bear Island accepts signed relays for NFT approvals. Under EIP-8151, users whose accounts take real code lose these relays but can still call directly. An EIP-7702 delegation keeps the signed path.

## Evidence

- [Relay verification](https://etherscan.io/address/0x109b42fc288999dc20d74e68e14b80e9454ab889#code) requires the recovered address to match the user.
- [Operator approvals](https://etherscan.io/address/0x109b42fc288999dc20d74e68e14b80e9454ab889#code) accept direct calls as well as relays.

## Reviewer notes

### Mechanism

executeMetaTransaction builds a message with the user's current nonce, address and function data, requires verify, increments the nonce and self-calls with the user address appended. verify compares the nonzero user to ecrecover of the typed message. ERC721Tradable overrides _msgSender through ContextMixin: self-calls extract the appended user, other calls use msg.sender. setApprovalForAll checks that the operator differs from the user, writes that user's approval and emits the event. It has no pause, time, allocation or external-call guard. At the pinned block totalSupply is 1; token 1 belongs to an account with empty code. A direct approval-revocation eth_call from that holder succeeds. The domain separator is read at the same block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 or signer-code alternative exists in verify; it uses ecrecover directly.
- Ruled out: Direct setApprovalForAll remains available; this is a shortcut notice, not a signature-only exit or entry restriction.
- Ruled out: The recovered user is an argument, not a stored operator key; no rotation claim is made.
- Ruled out: The relay checks and uses the signature in the same call; it is not a later voucher settlement.
- Ruled out: Dossier identifies this address as a non-proxy deployment. Its own totalSupply and ownerOf reads establish an issued NFT here.
- Ruled out: No replay is supplied by the dossier and no activation-only gas failure is claimed. The recovery uses Solidity ecrecover rather than an explicit fixed-gas call.
- Ruled out: No assertion about all assets held or their ownership is made; whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
