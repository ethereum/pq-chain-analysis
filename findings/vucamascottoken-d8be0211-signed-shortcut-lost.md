---
id: vucamascottoken-d8be0211-signed-shortcut-lost
format: 2
title: Vuca mascot claimers whose accounts take real code lose the signed claim
status: confirmed
severity: INFORMATIONAL
justification: Only an account that moves to real code loses the signed claim; its own transaction still claims.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd8be021178570781a3de04ca8733b46c0e99747e'
  name: VucaMascotToken
  code: verified
  code_url: https://etherscan.io/address/0xd8be021178570781a3de04ca8733b46c0e99747e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6b77f6d5542f6351dda3869c2b269553fb4d0734'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Before reopening the claim, tell users whose accounts take real code to claim by sending mint themselves
  with no signature.
evidence_level: source
checks:
- id: rec
  source: '0xd8be021178570781a3de04ca8733b46c0e99747e'
  file: contracts/mascot/VucaMascot.sol
  line: 42
  has: address signer = _hashTypedDataV4(keccak256(abi.encode(_STRUCT_HASH, req.from))).recover(signature);
  says: verify recovers the signer of the EIP-712 request with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: eq
  source: '0xd8be021178570781a3de04ca8733b46c0e99747e'
  file: contracts/mascot/VucaMascot.sol
  line: 43
  has: return signer == req.from;
  says: the recovered signer must be the request's sender
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0xd8be021178570781a3de04ca8733b46c0e99747e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery is the ecrecover precompile with all gas
  for:
  - notes
- id: mintsig
  source: '0xd8be021178570781a3de04ca8733b46c0e99747e'
  file: contracts/mascot/VucaMascot.sol
  lines:
  - 50
  - 53
  has: signer = req.from;
  says: with a signature, mint requires verify and claims for the request's sender
  for:
  - evidence-1
  - what
- id: direct
  source: '0xd8be021178570781a3de04ca8733b46c0e99747e'
  file: contracts/mascot/VucaMascot.sol
  line: 48
  has: address signer = tx.origin;
  says: without a signature, mint claims for the transaction's sender
  for:
  - action
  - evidence-1
  - justification
  - what
- id: window
  source: '0xd8be021178570781a3de04ca8733b46c0e99747e'
  file: contracts/mascot/VucaMascot.sol
  line: 49
  has: require(config.start <= block.timestamp && block.timestamp <= config.end, "Not active");
  says: mint works only between start and end
  for:
  - evidence-2
  - what
- id: mintto
  source: '0xd8be021178570781a3de04ca8733b46c0e99747e'
  file: contracts/mascot/VucaMascot.sol
  lines:
  - 54
  - 60
  has: _mint(signer, 0, 1, "");
  says: each account claims once, up to maxSupply, and gets one token
  for:
  - what
- id: cfg
  call: '0xd8be021178570781a3de04ca8733b46c0e99747e'
  fn: config()(uint32,uint32,uint256,uint256)
  is:
  - 1678719600
  - 1678863600
  - 650
  - 524
  says: the window ran from 2023-03-13 to 2023-03-15; 524 of 650 are claimed
  for:
  - evidence-2
  - what
- id: ts
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block's time is past the window's end
  for:
  - evidence-2
  - what
- id: setters
  source: '0xd8be021178570781a3de04ca8733b46c0e99747e'
  file: contracts/mascot/VucaMascot.sol
  lines:
  - 64
  - 74
  has: function setEnd(uint32 end) public onlyOwner {
  says: the owner can set maxSupply, start and end
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0xd8be021178570781a3de04ca8733b46c0e99747e'
  fn: owner()(address)
  is: '0x6b77f6d5542f6351dda3869c2b269553fb4d0734'
  says: the owner is set
  for:
  - action
  - what
- id: ownercode
  code: '0x6b77f6d5542f6351dda3869c2b269553fb4d0734'
  is: empty
  says: the owner is a single key with no code
  for:
  - action
  - what
- id: ownernonce
  nonce: '0x6b77f6d5542f6351dda3869c2b269553fb4d0734'
  is: 35
  says: the owner key has sent transactions
  for:
  - what
- id: pending
  call: '0xd8be021178570781a3de04ca8733b46c0e99747e'
  fn: pendingOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no ownership transfer is pending
  for:
  - notes
- id: norenounce
  source: '0xd8be021178570781a3de04ca8733b46c0e99747e'
  file: contracts/mascot/VucaMascot.sol
  lines:
  - 31
  - 32
  has: revert("renounceOwnership disabled");
  says: ownership cannot be renounced
  for:
  - notes
- id: no1271
  selector: '0xd8be021178570781a3de04ca8733b46c0e99747e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract never asks a signer through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: no1271legacy
  selector: '0xd8be021178570781a3de04ca8733b46c0e99747e'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 interface
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd8be021178570781a3de04ca8733b46c0e99747e'
  is: 0
  says: the address holds no ETH
  for:
  - notes
- id: own1155
  call: '0xd8be021178570781a3de04ca8733b46c0e99747e'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xd8be021178570781a3de04ca8733b46c0e99747e'
  - 0
  is: 0
  says: the address holds none of its own token
  for:
  - notes
- id: lastcall
  tx: '0x19b91edf3eec302394dc3ea77a3ed06cd19e65f3c904b78c271c4decb9b86626'
  to: '0xd8be021178570781a3de04ca8733b46c0e99747e'
  ok: true
  says: its latest call before the block is a holder's setApprovalForAll
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d8be0211, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: VUCA mascot token: the signed free claim checks only ECDSA, no ERC-1271; an account with real code
    keeps the unsigned mint, which pays tx.origin. INFORMATIONAL PQ-19; dormant (the window ended 2023-03-15, 524
    of 650 claimed; the owner, one live key, can reopen it with setEnd). Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (VucaMascot.sol 47-61) takes an ECDSA request or tx.origin directly; config shows the window ended with 524/650 claimed, and the owner key can reopen it via setStart/setEnd"
  claims: "a51bc5a0cd87104b3dc2d1447e167474093301aa78ee4b631230efe5ea6e2883"
related: []
---

## What happens

VucaMascotToken mints one free mascot to the account that signs a request with ECDSA, or to the transaction's sender when no signature is given. An account with real code loses only the signed way. The claim is closed since March 2023, 524 of 650 claimed; the owner, one key, can reopen it.

## Evidence

- [mint](https://etherscan.io/address/0xd8be021178570781a3de04ca8733b46c0e99747e#code) takes a request whose ECDSA signer equals its sender, or mints to the transaction's sender without a signature.
- [config](https://etherscan.io/address/0xd8be021178570781a3de04ca8733b46c0e99747e#readContract) shows the window ended at 1678863600 (2023-03-15) with 524 of 650 claimed; setEnd can move it.

## Reviewer notes

### Mechanism

mint (VucaMascot.sol 47-61) sets signer = tx.origin; it requires config.start <= now <= config.end (line 49). With a non-empty signature it requires verify(req, signature), which recovers the EIP-712 hash of ForwardRequest(from) with OpenZeppelin 4.8 ECDSA (ecrecover, all gas, ECDSA.sol 152) and compares it with req.from (lines 41-44), then sets signer = req.from. It then requires !claimed[signer] and maxSupply > totalClaimed, marks the claim and mints one token id 0 to signer. Under EIP-8151 a req.from with real code recovers nothing, so its signed request reverts; an EIP-7702 delegation still recovers. With an empty signature the token goes to tx.origin, which an account with code still is when it sends its own transaction (EIP-8141). At the block config is start 1678719600, end 1678863600, maxSupply 650, totalClaimed 524, and the block time is 1794969479, so mint reverts Not active. The owner 0x6b77...0734 (no code, nonce 35, no pending owner; renounceOwnership is disabled) can call setStart, setEnd and setMaxSupply (lines 64-74) and reopen it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature(bytes32,bytes) nor isValidSignature(bytes,bytes) is in the code.
- Ruled out: a break with nobody migrating: recovery uses Solidity ecrecover with all gas forwarded (ECDSA.sol 152), no fixed gas; the dossier lists no replays.
- Ruled out: a signature rechecked later: verify is checked in the same call that mints.
- Ruled out: a path closed for good: the window has ended, but the owner key is an account with no code and can move start and end.
- Ruled out: holdings: the address holds no ETH at the block; Etherscan lists no ERC-20, ERC-721 or ERC-1155 transfer to it, and the contract has no function that sends ETH or tokens out. Its three calls in the 90 days are setApprovalForAll, not claims.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
