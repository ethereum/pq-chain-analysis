---
id: synthtoken-7f985691-signed-shortcut-lost
format: 2
title: Tea-Wrapped USDC permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit is lost; a holder can still approve a spender by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7f985691b98c6874257eba1d8732d60eec1dccde'
  name: SynthToken
  code: verified
  code_url: https://etherscan.io/address/0x7f985691b98c6874257eba1d8732d60eec1dccde#code
  copies: 6
  family: 3b146cb678409fa8fca67f7416ab873f
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts move to real code to call approve instead of signing a permit; an EIP-7702 delegation
  keeps permit.
evidence_level: source
checks:
- id: name
  call: '0x7f985691b98c6874257eba1d8732d60eec1dccde'
  fn: name()(string)
  is: Tea-Wrapped USDC
  says: the token's name at the block
  for:
  - what
- id: permit-recover
  source: '0x7f985691b98c6874257eba1d8732d60eec1dccde'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 61
  - 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, reverts unless it is the owner, then approves
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x7f985691b98c6874257eba1d8732d60eec1dccde'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 132
  - 135
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: not-paused
  call: '0x7f985691b98c6874257eba1d8732d60eec1dccde'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: pause-scope
  source: '0x7f985691b98c6874257eba1d8732d60eec1dccde'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Pausable.sol'
  line: 30
  has: function _update(address from, address to, uint256 value) internal virtual override whenNotPaused
  says: the pause gates transfers, mint and burn only
  for:
  - notes
- id: supply
  call: '0x7f985691b98c6874257eba1d8732d60eec1dccde'
  fn: totalSupply()(uint256)
  is: '344735556529000000000000'
  says: tokens are in circulation at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-7f985691, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Tea-Wrapped USDC (tUSDC): permit uses OpenZeppelin ECDSA (no ERC-1271); approve stays open and
    the pause gates neither. ~344,735 tUSDC in circulation. The underlying token''s permit, Permit2 and the trusted
    forwarder check signatures elsewhere. LOW to INFORMATIONAL PQ-19. Refuter agrees; no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block and the header facts match the node. The signed path recovers with ECDSA only, with no ERC-1271 path, and a direct or admin path remains (or the pattern says what remains). An author and a refuter agreed, and the reader settled it. INFORMATIONAL fits a migration notice."
  claims: "64b21644bc5f02fc35632b69da9eb86ed596f56406b281ba816e2ac9b4ad5fd0"
related: []
---

## What happens

Tea-Wrapped USDC is a token whose permit sets an allowance when an ECDSA signature recovers to the named owner. A holder whose account takes real code can no longer sign a permit; approve by a direct call still works, and an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0x7f985691b98c6874257eba1d8732d60eec1dccde#code) recovers the signer with ECDSA and reverts unless it equals the owner.
- [approve](https://etherscan.io/address/0x7f985691b98c6874257eba1d8732d60eec1dccde#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

SynthToken inherits OpenZeppelin ERC20Permit. permit (ERC20Permit.sol, lines 44-67) checks the deadline, builds the EIP-712 hash with the owner's nonce, recovers the signer with ECDSA.recover and reverts unless it equals owner, then calls _approve(owner, spender, value). There is no ERC-1271 branch. approve (ERC20.sol, lines 132-136) calls the same _approve for _msgSender() with no signature. The pause flag gates only _update (transfers, mint, burn), not approvals, and paused() is false at the block. The contract is in use: totalSupply is about 344,735 tokens at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for owners with real code: permit has none (ERC20Permit.sol lines 57-64).
- Ruled out: a pause blocking the direct path: ERC20Pausable gates only _update (line 30), and paused() is false at the block.
- Ruled out: wrap's signed paths: the permit on the underlying token and the Permit2 permit are checked by those other contracts, not here; wrap(amount, recipient) also takes a plain allowance.
- Ruled out: a rated issue: OpenZeppelin ECDSA forwards all gas to the precompile, so no fixed gas amount here; the relayed path through the trusted forwarder checks signatures in the forwarder, not here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
