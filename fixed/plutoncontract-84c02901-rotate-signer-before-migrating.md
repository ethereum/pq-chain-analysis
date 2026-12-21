---
id: plutoncontract-84c02901-rotate-signer-before-migrating
format: 2
title: Payout claims stop if the owner's signing account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code, and the owner can first hand ownership to a new
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x84c02901c434763e2912c9a2240b03e035fdf771'
  name: PlutonContract
  code: verified
  code_url: https://etherscan.io/address/0x84c02901c434763e2912c9a2240b03e035fdf771#code
  copies: 5
  family: b3b7c9265e505f51bf96412aee935a33
  admin: '0x3e52f2832a6bad00ff192ade6ff934131205a9bd'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Move ownership to a new key with transferOwnership before the owner's account takes real code.
evidence_level: source
checks:
- id: sigsolver
  source: '0x84c02901c434763e2912c9a2240b03e035fdf771'
  file: src/Pluton.sol
  line: 91
  has: require(ECDSA.recover(hash, signature) == owner(), SignatureFailed());
  says: claimSolver pays only when the recovered signer is the owner
  for:
  - evidence-1
  - justification
  - what
- id: sigrefund
  source: '0x84c02901c434763e2912c9a2240b03e035fdf771'
  file: src/Pluton.sol
  line: 124
  has: require(ECDSA.recover(hash, signature) == owner(), SignatureFailed());
  says: refundUser pays only when the recovered signer is the owner
  for:
  - evidence-1
  - what
- id: sigaffiliate
  source: '0x84c02901c434763e2912c9a2240b03e035fdf771'
  file: src/Pluton.sol
  line: 156
  has: require(ECDSA.recover(hash, signature) == owner(), SignatureFailed());
  says: claimAffiliate pays only when the recovered signer is the owner
  for:
  - evidence-1
  - what
- id: recoverzero
  source: '0x84c02901c434763e2912c9a2240b03e035fdf771'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: an empty or zero ecrecover result is an invalid signature, so the claim reverts
  for:
  - what
- id: admin
  source: '0x84c02901c434763e2912c9a2240b03e035fdf771'
  file: src/Pluton.sol
  lines:
  - 175
  - 190
  has: emit ClaimAdmin(claimAddress, tokenAddress, amount, balanceAfter - balanceBefore);
  says: claimAdmin sends funds for the owner and emits ClaimAdmin, without writing any claim counter
  for:
  - notes
- id: counter
  source: '0x84c02901c434763e2912c9a2240b03e035fdf771'
  file: src/Pluton.sol
  line: 107
  has: lastSolverAddressAmount[claimerAddress][tokenAddress] += balanceAfter - balanceBefore;
  says: a signed claim updates the payee's running total
  for:
  - notes
- id: onlyowner
  source: '0x84c02901c434763e2912c9a2240b03e035fdf771'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 63
  - 66
  has: if (owner() != _msgSender()) {
  says: onlyOwner checks the caller, not a signature, so the owner calls transferOwnership directly
  for:
  - action
  - evidence-2
  - justification
- id: transfer
  source: '0x84c02901c434763e2912c9a2240b03e035fdf771'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 84
  - 90
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership, and so the signing role, to another address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: seltransfer
  selector: '0x84c02901c434763e2912c9a2240b03e035fdf771'
  fn: transferOwnership(address)
  says: the running code has transferOwnership
  for:
  - evidence-2
- id: no1271
  selector: '0x84c02901c434763e2912c9a2240b03e035fdf771'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the running code never names the ERC-1271 selector
  for:
  - notes
- id: owner
  call: '0x84c02901c434763e2912c9a2240b03e035fdf771'
  fn: owner()(address)
  is: '0x3e52f2832a6bad00ff192ade6ff934131205a9bd'
  says: the owner, whose signature the claims need
  for:
  - action
  - evidence-3
- id: ownercode
  code: '0x3e52f2832a6bad00ff192ade6ff934131205a9bd'
  is: empty
  says: the owner's account has no code, so its signatures recover today
  for:
  - evidence-3
- id: ownernonce
  nonce: '0x3e52f2832a6bad00ff192ade6ff934131205a9bd'
  is: 16
  says: the owner key has sent 16 transactions
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x84c02901c434763e2912c9a2240b03e035fdf771'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - what
- id: depeth
  source: '0x84c02901c434763e2912c9a2240b03e035fdf771'
  file: src/Pluton.sol
  lines:
  - 55
  - 60
  has: msg.value >= plutonRequest.amountIn,
  says: pluton takes ETH from the caller
  for:
  - whose
- id: deptoken
  source: '0x84c02901c434763e2912c9a2240b03e035fdf771'
  file: src/Pluton.sol
  line: 64
  has: token.safeTransferFrom(msg.sender, address(this), plutonRequest.amountIn);
  says: pluton takes tokens from the caller
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-84c02901, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: the owner is a stored key that signs claims for others and transferOwnership replaces,
    so the card should be PQ-17 (rotate-signer-before-migrating); claimAdmin is not the same act (it does not record
    the claim counters and claimants have no direct path), so PQ-19''s ''the direct call still works'' line is wrong
    here. (the card was edited after this answer)'
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pluton contract: the solver, refund and affiliate claims pay out only on an ECDSA signature by
    the stored owner key, with no ERC-1271 path; transferOwnership replaces that key. Re-rated from LOW to INFORMATIONAL
    PQ-17 on the row''s own issue: claims stop only if the owner''s account takes real code, so move ownership to
    a new key first. Reader correction on the refuter''s objection: the author first filed it as signed-shortcut-lost
    (PQ-19) through claimAdmin, but claimAdmin is not the same act (it writes none of the claim counters and claimants
    have no direct call), so it is ruled out and the card is PQ-17. No ETH held at the block; whether this copy
    is still in use is left open.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimSolver/refundUser/claimAffiliate require ECDSA.recover == owner() (Pluton.sol:91,124,156); owner is replaceable via transferOwnership, codeless; no 1271; claimAdmin is owner-only"
  claims: "5948e05086a0835e68a993ca69b0f73e6e2c232bbb1fb04b499c9b6a7b1ba1ad"
related: []
---

## What happens

This contract pays solvers, refunds users and pays affiliates when the owner's ECDSA signature approves the payout. If the owner's account takes real code, those claims are refused until the owner key is replaced; an EIP-7702 delegation keeps working. The contract holds no ETH today.

## Evidence

- [claimSolver](https://etherscan.io/address/0x84c02901c434763e2912c9a2240b03e035fdf771#code), refundUser and claimAffiliate each require the recovered signer to equal the owner.
- [transferOwnership](https://etherscan.io/address/0x84c02901c434763e2912c9a2240b03e035fdf771#code) lets the owner replace itself, and so the key the claims must recover to.
- The [owner](https://etherscan.io/address/0x3e52f2832a6bad00ff192ade6ff934131205a9bd) has no code at the block, so it signs today.

## Reviewer notes

### Mechanism

claimSolver, refundUser and claimAffiliate (Pluton.sol lines 78-173) build an EIP-712 hash of the payee, token, amount and the payee's running total, and require ECDSA.recover(hash, signature) == owner() (lines 91, 124, 156). OpenZeppelin's tryRecover calls ecrecover and treats a zero result as an invalid signature (ECDSA.sol lines 148-150), so under EIP-8151 a signature by an owner whose account has real code reverts. The payout then sends ETH or the token to the payee and adds what arrived to the payee's running total (lines 107, 139, 171). The owner is a stored key: transferOwnership (Ownable lines 84-90, onlyOwner, a msg.sender check at lines 63-66) replaces it, and the claims then need the new owner's signature. The owner at the block is an account without code with 16 transactions sent. The contract holds no ETH; funds arrive through pluton (lines 51-76), which takes ETH or tokens from the caller.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: A signed shortcut with a direct path beside it: claimAdmin (lines 175-190) lets the owner send funds without a signature, but it is not the same act: it does not update lastSolverAddressAmount, lastRefundAddressAmount or lastAffiliateAddressAmount (lines 107, 139, 171) and emits ClaimAdmin, and the solvers, users and affiliates who submit claims have no direct call at all.
- Ruled out: An ERC-1271 path for an owner with code: the three signed functions only compare ECDSA.recover with owner() (lines 91, 124, 156), and the ERC-1271 selector 0x1626ba7e is absent from the runtime code.
- Ruled out: A rated finding where a payee already relied on a signed claim (signature checked again later): the owner can already void any claim it signed without migrating, by withdrawing the funds with claimAdmin or by transferring ownership, which changes the address the signature must match; so migrating adds nothing and this is a notice.
- Ruled out: A fixed gas amount: OpenZeppelin's ECDSA calls ecrecover through Solidity with all remaining gas (ECDSA.sol line 148); the dossier lists no replays.
- Ruled out: A dead or unset key: owner() is 0x3e52f2832a6bad00ff192ade6ff934131205a9bd, an account with no code and nonce 16.

### Questions

- Is this address still in use, or a retired copy? The row's old note says four more addresses run its code and it had no call in 90 days, but the dossier names no copies and no transactions, and no logs were read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
