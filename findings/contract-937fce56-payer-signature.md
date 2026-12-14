---
id: contract-937fce56-payer-signature
format: 2
title: FlowPay payment clone accepts a payer's ECDSA signature before ERC-1271
status: confirmed
severity: HIGH
justification: Payers' approvals stay forgeable after they migrate; the clone cannot change, so only payers can revoke.
category: quantum-exposure
pattern: PQ-2
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x937fce560fe3182f544ecb493d64af804e5efe08"
  name: "FlowPayRouterImpl"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x937fce560fe3182f544ecb493d64af804e5efe08#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy clones that ask the payer's account before trying ECDSA, and tell payers to revoke approvals to this one.
evidence_level: source
checks:
- id: clone
  bytecode: '0x937fce560fe3182f544ecb493d64af804e5efe08'
  has: 363d3d373d3d3d363d73189689f9d88b76eeca4461575dab31a9ede92c3a5af4
  says: the address is a fixed minimal clone of the FlowPay router logic
  for:
  - what
  - evidence-3
  - notes
- id: ecdsa-first
  source: '0x189689f9d88b76eeca4461575dab31a9ede92c3a'
  file: src/base/MerchantClone.sol
  line: 54
  has: if (ECDSA.tryRecoverCalldata(digest, sig) == signer) return true;
  says: a signature that ECDSA recovers to the signer passes before any account code is asked
  for:
  - what
  - evidence-1
  - justification
- id: erc1271-after
  source: '0x189689f9d88b76eeca4461575dab31a9ede92c3a'
  file: src/base/MerchantClone.sol
  line: 55
  has: return signer.code.length != 0 && SignatureCheckerLib.isValidERC1271SignatureNowCalldata(signer, digest, sig);
  says: ERC-1271 is asked only when ECDSA did not recover the signer
  for:
  - evidence-1
  - action
- id: payer-sig
  source: '0x189689f9d88b76eeca4461575dab31a9ede92c3a'
  file: src/FlowPayRouterImpl.sol
  lines:
  - 172
  - 177
  has: _requirePayerSig(payer, digest, payerSig);
  says: with a payer signature, the payer need not send the call
  for:
  - what
  - evidence-2
- id: permit-path
  source: '0x189689f9d88b76eeca4461575dab31a9ede92c3a'
  file: src/FlowPayRouterImpl.sol
  line: 87
  has: _requirePayerAuthorization(i.payer, digest, payerSig);
  says: payWithPermit accepts the payer's signature
  for:
  - evidence-2
- id: pull
  source: '0x189689f9d88b76eeca4461575dab31a9ede92c3a'
  file: src/FlowPayRouterImpl.sol
  line: 188
  has: i.token.safeTransferFrom(i.payer, s.payee, s.amount);
  says: the payment pulls the payer's tokens to each payee
  for:
  - what
  - evidence-2
  - justification
- id: payees
  source: '0x189689f9d88b76eeca4461575dab31a9ede92c3a'
  file: src/libraries/SplitLib.sol
  line: 29
  has: if (payee == address(0) || payee == address(this) || payee == payer) revert InvalidPayee();
  says: payees may be any address except zero, the clone and the payer
  for:
  - notes
- id: quote
  source: '0x189689f9d88b76eeca4461575dab31a9ede92c3a'
  file: src/FlowPayRouterImpl.sol
  line: 167
  has: _requireQuote(digest, quoteSig);
  says: every payment also needs the merchant's quote signature
  for:
  - notes
- id: quote-signer
  call: '0x937fce560fe3182f544ecb493d64af804e5efe08'
  fn: quoteSigner()(address)
  is: '0x9e22f8e254e2f840625721c29a599d1ce84777c0'
  says: the clone's merchant quote signer
  for:
  - notes
- id: quote-signer-code
  code: '0x9e22f8e254e2f840625721c29a599d1ce84777c0'
  is: empty
  says: the quote signer has no code
  for:
  - notes
- id: no-setter
  source: '0x189689f9d88b76eeca4461575dab31a9ede92c3a'
  file: src/base/MerchantClone.sol
  line: 12
  has: 'There is no initializer, owner or setter: the signer of a clone can never change.'
  says: the logic has no owner or setter
  for:
  - evidence-3
  - justification
- id: no-upgrade
  selector: '0x189689f9d88b76eeca4461575dab31a9ede92c3a'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the logic has no upgrade function
  for:
  - evidence-3
  - justification
- id: no-owner
  selector: '0x189689f9d88b76eeca4461575dab31a9ede92c3a'
  fn: owner()
  absent: true
  says: the logic has no owner function
  for:
  - evidence-3
  - justification
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MerchantClone.sol:54 returns true as soon as ECDSA recovers the signer and asks ERC-1271 only at line 55; the 65-byte clone and its logic have no owner, setter or upgrade."
  claims: "38e0d586e9dd2ef9e7276858f382ec09ef0b1bce7be447f8a2c42c72fea57d5b"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the payer's ECDSA-first recovery with the ERC-1271 fallback, the quote-signer requirement and the missing setters are read in verified source at the block"
  claims: "ed05a227a91c9b60fc76ba67fa92805cbbdeebc160fb77714574aaab2a689e13"
related: []
---

## What happens

This FlowPay clone pays merchants' splits from a payer's token allowance once the payer signs the payment. It tries ECDSA before asking the payer's account through ERC-1271, so a quantum attacker who recovers a payer's old key can spend what that payer approved, even after it moved to new keys.

## Evidence

- [_isValidSignature](https://etherscan.io/address/0x189689f9d88b76eeca4461575dab31a9ede92c3a#code) accepts a signature that ECDSA recovers to the payer and asks the payer's account through ERC-1271 only otherwise.
- [payWithPermit](https://etherscan.io/address/0x189689f9d88b76eeca4461575dab31a9ede92c3a#code) takes the payer's signature in place of the payer sending the call, then pulls the payer's tokens to the payees.
- [MerchantClone](https://etherscan.io/address/0x189689f9d88b76eeca4461575dab31a9ede92c3a#code) has no owner, setter or upgrade, and [this clone](https://etherscan.io/address/0x937fce560fe3182f544ecb493d64af804e5efe08#code) is a fixed copy of that logic.

## Reviewer notes

### Mechanism

payWithPermit and payWithDaiPermit (FlowPayRouterImpl.sol, lines 79 and 95) call _accept, which checks the splits, the deadline and the merchant quote (line 167), then _requirePayerAuthorization (lines 172 to 177): with a non-empty payerSig it calls _requirePayerSig, so the payer need not send the call. _isValidSignature (MerchantClone.sol, lines 52 to 56) returns true as soon as ECDSA recovers the payer, and asks ERC-1271 only when it does not. _pullDirect then moves the payer's tokens to each payee (line 188), from the allowance the payer gave this clone; SplitLib refuses only zero, the clone and the payer as payees. A quantum attacker needs the payer's key and the merchant quote key, both ECDSA, and can then name itself as payee. A payer who keeps its address and moves to post-quantum keys (a delegation or account code) stays forgeable, because ECDSA is tried first. The clone is a 65-byte EIP-1167 copy with the quote signer appended; the logic has no owner or upgrade, so nobody can change the order of the checks here.

### Checks

- eth_getCode at block 26,590,000: 65 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- a 65-byte EIP-1167 clone: its 45 bytes delegatecall the logic address fixed in them, followed by the quote signer; neither the clone nor its logic has an upgrade function
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x937fce560fe3182f544ecb493d64af804e5efe08: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- The quote signer is an address with no code that has sent no transaction at this block.
- Ruled out under EIP-8151: a payer whose account takes code falls through to ERC-1271, so nothing breaks at activation.
- Not established: whether any payer has approved this clone; it has made no payment.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judgment filled from verified source and the contract's event history.
- 2026-12-10: checked again and confirmed for issue #961, every check re-run at block 26,590,000.
