---
id: onairdrop-0e4b875e-rotate-signer-before-migrating
format: 2
title: Airdrop claim signers must rotate their key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Claims need an operator key's signature; the owner can replace that key before its holder's account
  takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e4b875ec04a2dc34ec261d188310eb16f8b2767'
  name: ONAirdrop
  code: verified
  code_url: https://etherscan.io/address/0x0e4b875ec04a2dc34ec261d188310eb16f8b2767#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3cd986f0756cf2c1a401487222c177ff963f27a0'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 52
impact: liveness
action: Add a replacement operator key with addOperator and remove the old key with removeOperator before that account
  takes real code.
evidence_level: source
checks:
- id: claim-entry
  source: '0x0e4b875ec04a2dc34ec261d188310eb16f8b2767'
  file: ONAirdrop.sol
  lines:
  - 3767
  - 3780
  has: external nonReentrant onlyPostTGE
  says: claim takes the proof and the payload, and runs only after the token generation event
  for:
  - what
- id: beneficiary
  source: '0x0e4b875ec04a2dc34ec261d188310eb16f8b2767'
  file: ONAirdrop.sol
  line: 3772
  has: 'beneficiary: msg.sender,'
  says: the claimant is the beneficiary of the proof, so the tokens go to the caller
  for:
  - what
  - whose
- id: recover
  source: '0x0e4b875ec04a2dc34ec261d188310eb16f8b2767'
  file: ONAirdrop.sol
  lines:
  - 3647
  - 3649
  has: address signer = abi.encode(payload).toEthSignedMessageHash().recover(
  says: the signer is recovered from the encoded payload with ECDSA
  for:
  - evidence-1
  - what
- id: gate
  source: '0x0e4b875ec04a2dc34ec261d188310eb16f8b2767'
  file: ONAirdrop.sol
  line: 3652
  has: if (!operatorMap[signer]) {
  says: the recovered address must be in the operator map
  for:
  - evidence-1
  - justification
  - what
- id: refuse
  source: '0x0e4b875ec04a2dc34ec261d188310eb16f8b2767'
  file: ONAirdrop.sol
  line: 3653
  has: revert InvalidProofSigner(signer);
  says: a signer outside the operator map is refused
  for:
  - evidence-1
  - justification
- id: window
  source: '0x0e4b875ec04a2dc34ec261d188310eb16f8b2767'
  file: ONAirdrop.sol
  line: 3657
  has: if (block.timestamp > payload.timestamp + 300) {
  says: a proof is usable for 300 seconds after its timestamp
  for:
  - notes
- id: transfer
  source: '0x0e4b875ec04a2dc34ec261d188310eb16f8b2767'
  file: ONAirdrop.sol
  line: 3669
  has: _getToken().transfer(payload.beneficiary, payload.amount)
  says: the claim pays the beneficiary from the contract's token balance
  for:
  - what
  - whose
- id: token
  source: '0x0e4b875ec04a2dc34ec261d188310eb16f8b2767'
  file: ONAirdrop.sol
  lines:
  - 3688
  - 3690
  has: return ONTokenInterface(onVestingMain.getTokenAddress());
  says: the token paid is the one the vesting contract names
  for:
  - notes
- id: payload-fields
  source: '0x0e4b875ec04a2dc34ec261d188310eb16f8b2767'
  file: ONAirdrop.sol
  lines:
  - 3539
  - 3546
  has: struct ProofPayload { address beneficiary; uint256 amount; uint256 nonce; address contractAddress; uint64
    chainid; uint64 timestamp; }
  says: the signed payload binds the beneficiary, amount, nonce, chain, contract and timestamp
  for:
  - notes
- id: add-op
  source: '0x0e4b875ec04a2dc34ec261d188310eb16f8b2767'
  file: ONAirdrop.sol
  line: 3789
  has: function addOperator(address[] calldata listOperator) external onlyOwner {
  says: addOperator adds operator keys and only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove-op
  source: '0x0e4b875ec04a2dc34ec261d188310eb16f8b2767'
  file: ONAirdrop.sol
  lines:
  - 3797
  - 3800
  has: function removeOperator( address[] calldata listOperator ) external onlyOwner {
  says: removeOperator clears operator keys and only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: map-add
  source: '0x0e4b875ec04a2dc34ec261d188310eb16f8b2767'
  file: ONAirdrop.sol
  lines:
  - 3616
  - 3620
  has: operatorMap[listOperator[i]] = true;
  says: adding an operator writes true in the operator map
  for:
  - action
- id: map-remove
  source: '0x0e4b875ec04a2dc34ec261d188310eb16f8b2767'
  file: ONAirdrop.sol
  lines:
  - 3627
  - 3631
  has: operatorMap[listOperator[i]] = false;
  says: removing an operator writes false in the operator map
  for:
  - action
- id: only-owner
  source: '0x0e4b875ec04a2dc34ec261d188310eb16f8b2767'
  file: ONAirdrop.sol
  lines:
  - 101
  - 104
  has: if (owner() != _msgSender()) { revert OwnableUnauthorizedAccount(_msgSender()); }
  says: the owner check reverts for any caller that is not the owner
  for:
  - action
  - evidence-2
  - justification
- id: ecdsa-empty
  source: '0x0e4b875ec04a2dc34ec261d188310eb16f8b2767'
  file: ONAirdrop.sol
  lines:
  - 3481
  - 3484
  has: if (signer == address(0)) {
  says: a recovery that returns no address is an error, not a zero signer
  for:
  - notes
- id: ecdsa-revert
  source: '0x0e4b875ec04a2dc34ec261d188310eb16f8b2767'
  file: ONAirdrop.sol
  line: 3516
  has: revert ECDSAInvalidSignature();
  says: and it reverts the claim with ECDSAInvalidSignature
  for:
  - what
- id: owner
  call: '0x0e4b875ec04a2dc34ec261d188310eb16f8b2767'
  fn: owner()(address)
  is: '0x3cd986f0756cf2c1a401487222c177ff963f27a0'
  says: the owner that can replace an operator key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x3cd986f0756cf2c1a401487222c177ff963f27a0'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - evidence-2
- id: owner-nonce
  nonce: '0x3cd986f0756cf2c1a401487222c177ff963f27a0'
  is: 61
  says: the owner has sent 61 transactions, so it is a live account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: operator-code
  code: '0xd856305562d189daec241e22826b901aa2eba795'
  is: empty
  says: the operator key has no code at the block
  for:
  - evidence-3
- id: operator-nonce
  nonce: '0xd856305562d189daec241e22826b901aa2eba795'
  is: 0
  says: it has sent no transaction of its own; a key that only signs need not
  for:
  - notes
- id: operator-slot
  storage: '0x0e4b875ec04a2dc34ec261d188310eb16f8b2767'
  slot: '0xb610ff467ce4a2af511ff6a415ba508a3ed1da8c4b97cba3bb69640364fc71a5'
  is: 1
  says: the operator map holds true for 0xd856…ba795 at the block
  for:
  - evidence-3
- id: is-operator
  call: '0x0e4b875ec04a2dc34ec261d188310eb16f8b2767'
  fn: isOperator(address)(bool)
  args:
  - '0xd856305562d189daec241e22826b901aa2eba795'
  is: true
  says: the contract answers that 0xd856…ba795 is an operator at the block
  for:
  - evidence-3
- id: tge
  call: '0x059ae3e163aba361e6c4a0beec4891bd36eb19e3'
  fn: isTGE()(bool)
  is: true
  says: the token generation event has started, so claim is live
  for:
  - what
- id: token-addr
  call: '0x0e4b875ec04a2dc34ec261d188310eb16f8b2767'
  fn: getToken()(address)
  is: '0x33f6be84becff45ea6aa2952d7ef890b44bfb59d'
  says: the token the claim pays, read from the vesting contract
  for:
  - notes
- id: token-symbol
  call: '0x33f6be84becff45ea6aa2952d7ef890b44bfb59d'
  fn: symbol()(string)
  is: 'ON'
  says: the token's symbol is ON
  for:
  - notes
- id: token-balance
  call: '0x33f6be84becff45ea6aa2952d7ef890b44bfb59d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0e4b875ec04a2dc34ec261d188310eb16f8b2767'
  is: 363705732953845363000000
  says: the contract holds 363,705.73 ON for airdrop claims at the block
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0e4b875ec04a2dc34ec261d188310eb16f8b2767'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: zero-sig
  call: '0x0e4b875ec04a2dc34ec261d188310eb16f8b2767'
  fn: claim(bytes,(uint256,uint256,uint64))()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  - - 1
    - 0
    - 0
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: '0xf645eedf'
  says: a signature that recovers nothing reverts the claim, as an account with real code would
  for:
  - what
- id: other-key
  call: '0x0e4b875ec04a2dc34ec261d188310eb16f8b2767'
  fn: claim(bytes,(uint256,uint256,uint64))()
  args:
  - '0x185a5f61ed938f984958aa83d639de5d17d2c529cc7991e74fea7d40d25a7c4d583d58e70e5e131d49c7d0c854db2dc6dfa62605108e31d02e955ee1da0d86361b'
  - - 1
    - 0
    - 0
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: '0xd90fe8e1'
  says: a valid signature from a key outside the operator map is refused
  for:
  - evidence-1
- id: real-claim
  call: '0x0e4b875ec04a2dc34ec261d188310eb16f8b2767'
  fn: claim(bytes,(uint256,uint256,uint64))()
  args:
  - '0xada7efbab76c6f9316d485b0bc81ee55d256cb2d53e7ccbf01927a10e8a1d7d02489e1e6679b422920b4cb790f87f8eb3a1d9e3ef68fc7443c96b3f3fecb7d531c'
  - - 29000000000000000000
    - 0
    - 1791345875
  from: '0x79bf5bcff8a72b0484091b77d68c0d2180f1f572'
  at: 26137999
  is: []
  says: the proof this operator key signed is accepted at the block before its transaction
  for:
  - what
- id: signer-named
  call: '0x0e4b875ec04a2dc34ec261d188310eb16f8b2767'
  fn: claim(bytes,(uint256,uint256,uint64))()
  args:
  - '0xada7efbab76c6f9316d485b0bc81ee55d256cb2d53e7ccbf01927a10e8a1d7d02489e1e6679b422920b4cb790f87f8eb3a1d9e3ef68fc7443c96b3f3fecb7d531c'
  - - 29000000000000000000
    - 0
    - 1791345875
  from: '0x79bf5bcff8a72b0484091b77d68c0d2180f1f572'
  at: 26137999
  override:
    '0x0e4b875ec04a2dc34ec261d188310eb16f8b2767':
      stateDiff:
        '0xb610ff467ce4a2af511ff6a415ba508a3ed1da8c4b97cba3bb69640364fc71a5': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xd90fe8e1000000000000000000000000d856305562d189daec241e22826b901aa2eba795'
  says: with that key cleared from the map the same proof is refused, naming 0xd856…ba795 as the signer
  for:
  - evidence-3
- id: tx
  tx: '0xf9b8f73c72a2ab1b417c154c3a60a8ea7a61aa5117d7f987fecbb6c0072d8ef7'
  to: '0x0e4b875ec04a2dc34ec261d188310eb16f8b2767'
  ok: true
  says: the claim of that proof is a real transaction that succeeded
  for:
  - evidence-3
- id: gas
  bytecode: '0x0e4b875ec04a2dc34ec261d188310eb16f8b2767'
  has: 6020604051602081039080840390855afa
  says: the recovery calls the precompile with all remaining gas, not a fixed amount
  for:
  - notes
- id: no-1271
  bytecode: '0x0e4b875ec04a2dc34ec261d188310eb16f8b2767'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 entry
  for:
  - notes
- id: no-proxy
  storage: '0x0e4b875ec04a2dc34ec261d188310eb16f8b2767'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so no upgrade replaces this code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0e4b875e, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ONAirdrop (verified, 4,515 bytes): claim recovers with ECDSA and requires the recovered address to
    be in a stored operator map, which only the live code-less owner (0x3cd9..., nonce 61) can write through onlyOwner
    addOperator/removeOperator; the current operator 0xd856... is a code-less signing key, and a recovery that returns
    nothing reverts ECDSAInvalidSignature. Kept PQ-17, INFORMATIONAL, impact liveness, whose users: the ON balance
    (363,705.73, unpriced) is paid to claimants, and the proof is checked in the call that pays it, so it is not
    PQ-15. Fix: add a replacement operator and remove the old one before its account takes real code. Open question:
    which accounts are in the operator set at the block, which only the events show; the card stays a candidate.
    The refuter agreed and re-derived the claim transaction''s signer.'
- who: "reader-70"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks re-run: the source lines for claim's ECDSA recovery and the operator-map gate, the onlyOwner add and remove, the live code-less owner, the code-less operator and its map slot, a valid signature from a non-operator refused with the signer named, a zero-recovery revert, the real claim passing and failing when the operator slot is cleared, the ON balance and the empty EIP-1967 slots. PQ-17 INFORMATIONAL follows: a stored signer set with an owner-only setter whose migration stops claims."
  claims: "bf0cc495a6b8363ab018a8c8642617c711391314c01d189df98b910623694592"
related: []
---

## What happens

A claim pays ON tokens to the caller when a signature recovers to an address in the stored operator set. If an operator key's account takes real code, claim reverts until the owner replaces the key; an EIP-7702 delegation still works. It holds the airdrop's ON tokens and claims still work.

## Evidence

- The [verified source](https://etherscan.io/address/0x0e4b875ec04a2dc34ec261d188310eb16f8b2767#code) recovers the signer with ECDSA and reverts unless the address is in the operator map; a valid signature from another key is refused.
- Only the owner can replace an operator key, with [addOperator and removeOperator](https://etherscan.io/address/0x0e4b875ec04a2dc34ec261d188310eb16f8b2767#code); the owner is [0x3cd9…27a0](https://etherscan.io/address/0x3cd986f0756cf2c1a401487222c177ff963f27a0), an account with no code that has sent 61 transactions.
- The operator key [0xd856…ba795](https://etherscan.io/address/0xd856305562d189daec241e22826b901aa2eba795) has no code at the block, and the [claim](https://etherscan.io/tx/0xf9b8f73c72a2ab1b417c154c3a60a8ea7a61aa5117d7f987fecbb6c0072d8ef7) it signed succeeded.

## Reviewer notes

### Mechanism

claim (3767-3780) builds a ProofPayload with beneficiary msg.sender, this chain's id, this address, and the amount, nonce and timestamp given, then calls _claim (3642-3679). _claim hashes abi.encode(payload) with the Ethereum signed message prefix (3002-3012) and recovers the signer with ECDSA (3647-3649); it reverts InvalidProofSigner unless operatorMap[signer] is true (3652-3653). A proof is valid for 300 seconds (3657) and must carry the caller's nonce (3662); the token read from the vesting main (3688-3690) goes to the beneficiary (3669). operatorMap is written only in _addOperator and _removeOperator (3616-3631), reached from addOperator (3789) and removeOperator (3797-3800), both onlyOwner (86-88, 101-104). The owner is 0x3cd986f0756cf2c1a401487222c177ff963f27a0, an account with no code whose nonce is 61. At the block operatorMap[0xd856305562d189daec241e22826b901aa2eba795] is true, that account has no code, and the claim it signed at block 26,138,000 went through. A recovery that returns nothing is an error that reverts ECDSAInvalidSignature (3481-3484, 3516), which EIP-8151 makes it do for an account with real code. isTGE on the vesting main is true, so claim is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an operator with real code: _claim compares only the ECDSA recovery with the operator map, and neither ERC-1271 selector is in the code.
- Ruled out: the operator key unset or already an account with real code: the operator map holds true for 0xd856…ba795 at the block, and that account has no code.
- Ruled out: the path closed for good: the owner is a live account with no code that can call addOperator and removeOperator.
- Ruled out: another party's signature re-checked later: each proof is checked in the call that pays it, within 300 seconds.
- Ruled out: a fixed gas amount on the recovery: the precompile is called with GAS, so the higher price does not strand it.
- Ruled out: an upgrade that could replace the code: the EIP-1967 implementation and admin slots are empty.
- Ruled out: a payout path beside claim: the verified source moves tokens only in _claim (3669), after the operator check; the owner setters move nothing.
- Ruled out: a real transaction of this code failing under the change: the study's record holds no run of one.
- Ruled out: what it holds: no ETH and 363,705.73 ON at the block; ON is not a priced token, so the card's value reads zero.
- Ruled out: a dormant contract: the token generation event has started and a claim signed by the operator key went through.

### Questions

- Which accounts are in the operator set at block 26,438,999? Only the AddOperator and RemoveOperator events show it; 0xd856…ba795 is the key that signed the latest claim traced.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
