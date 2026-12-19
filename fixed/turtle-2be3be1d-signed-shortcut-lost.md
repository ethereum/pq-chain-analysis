---
id: turtle-2be3be1d-signed-shortcut-lost
format: 2
title: Turtle holders whose accounts take real code lose signed permit and delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed path, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2be3be1d8a556954320c2252df4f891f64699d50'
  name: Turtle
  code: verified
  code_url: https://etherscan.io/address/0xe7d1828964612d07831e250d2fa2a1d7727fced7#code
  proxy_of: '0xe7d1828964612d07831e250d2fa2a1d7727fced7'
  copies: 2
  family: ba00a2cec973e9da24766d0de3fc6b92
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that the seven-argument permit and delegateBySig stop once their account takes real code; direct
  calls still work.
evidence_level: source
checks:
- id: impl
  storage: '0x2be3be1d8a556954320c2252df4f891f64699d50'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xe7d1828964612d07831e250d2fa2a1d7727fced7'
  says: the proxy delegates to the Turtle implementation
  for:
  - evidence-1
- id: name
  call: '0x2be3be1d8a556954320c2252df4f891f64699d50'
  fn: name()(string)
  is: Turtle
  says: the token's name is Turtle
  for:
  - what
- id: supply
  call: '0x2be3be1d8a556954320c2252df4f891f64699d50'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: authority
  call: '0x2be3be1d8a556954320c2252df4f891f64699d50'
  fn: authority()(address)
  is: '0xC93640bCB0Eb302681535f985f5e9feb7fe60dd4'
  says: the token's access authority is set
  for:
  - notes
- id: permit7-fn
  selector: '0xe7d1828964612d07831e250d2fa2a1d7727fced7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the seven-argument permit
  for:
  - evidence-1
  - what
- id: permit7-recover
  source: '0xe7d1828964612d07831e250d2fa2a1d7727fced7'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the seven-argument permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit7-match
  source: '0xe7d1828964612d07831e250d2fa2a1d7727fced7'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 67
  has: if (signer != owner) {
  says: the recovered address must equal the holder
  for:
  - evidence-1
  - justification
  - what
- id: permit7-approve
  source: '0xe7d1828964612d07831e250d2fa2a1d7727fced7'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: _approve(owner, spender, value);
  says: a matching signature sets the holder's allowance
  for:
  - what
- id: ecrecover
  source: '0xe7d1828964612d07831e250d2fa2a1d7727fced7'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: approve-fn
  selector: '0xe7d1828964612d07831e250d2fa2a1d7727fced7'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: approve-owner
  source: '0xe7d1828964612d07831e250d2fa2a1d7727fced7'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  line: 151
  has: address owner = _msgSender();
  says: approve takes the caller as the allowance owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-set
  source: '0xe7d1828964612d07831e250d2fa2a1d7727fced7'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  line: 152
  has: _approve(owner, spender, value);
  says: approve writes the caller's allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0x2be3be1d8a556954320c2252df4f891f64699d50'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - 0
  from: '0x000000000000000000000000000000000000dead'
  is: true
  says: a direct approve call from an account succeeds at this block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegateby-fn
  selector: '0xe7d1828964612d07831e250d2fa2a1d7727fced7'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - evidence-1
  - what
- id: delegateby-recover
  source: '0xe7d1828964612d07831e250d2fa2a1d7727fced7'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  line: 177
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegateby-acts
  source: '0xe7d1828964612d07831e250d2fa2a1d7727fced7'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  line: 184
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the recovered signer's votes
  for:
  - evidence-1
  - justification
  - what
- id: delegate-fn
  selector: '0xe7d1828964612d07831e250d2fa2a1d7727fced7'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - action
  - evidence-2
  - what
- id: delegate-owner
  source: '0xe7d1828964612d07831e250d2fa2a1d7727fced7'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  line: 159
  has: address account = _msgSender();
  says: delegate takes the caller as the account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-set
  source: '0xe7d1828964612d07831e250d2fa2a1d7727fced7'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  line: 160
  has: _delegate(account, delegatee);
  says: delegate sets the caller's own delegatee
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-call
  call: '0x2be3be1d8a556954320c2252df4f891f64699d50'
  data: '0x5c19a95c000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: a direct delegate call from an account succeeds at this block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bytes-permit-fn
  selector: '0xe7d1828964612d07831e250d2fa2a1d7727fced7'
  fn: permit(address,address,uint256,uint256,bytes)
  says: the code has the bytes-signature permit overload
  for:
  - evidence-3
- id: bytes-permit
  source: '0xe7d1828964612d07831e250d2fa2a1d7727fced7'
  file: src/Turtle.sol
  line: 94
  has: if (!SignatureChecker.isValidSignatureNow(owner, hash, signature)) {
  says: the bytes-signature permit checks the owner through SignatureChecker
  for:
  - evidence-3
- id: sigcheck-code
  source: '0xe7d1828964612d07831e250d2fa2a1d7727fced7'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  line: 23
  has: if (signer.code.length == 0) {
  says: SignatureChecker uses ECDSA only for an owner without code
  for:
  - evidence-3
- id: sigcheck-1271
  source: '0xe7d1828964612d07831e250d2fa2a1d7727fced7'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  line: 27
  has: return isValidERC1271SignatureNow(signer, hash, signature);
  says: an owner with code is checked through ERC-1271 instead
  for:
  - evidence-3
- id: init
  call: '0x2be3be1d8a556954320c2252df4f891f64699d50'
  fn: initialize(address,uint256)()
  args:
  - '0x000000000000000000000000000000000000beef'
  - 0
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xf92ee8a9'
  says: initialize is already used, so the token is initialized
  for:
  - notes
- id: upgrade-fn
  selector: '0xe7d1828964612d07831e250d2fa2a1d7727fced7'
  fn: upgradeToAndCall(address,bytes)
  says: the implementation has a UUPS upgrade function
  for:
  - notes
- id: upgrade-auth
  source: '0xe7d1828964612d07831e250d2fa2a1d7727fced7'
  file: src/Turtle.sol
  line: 143
  has: function _authorizeUpgrade(address) internal override restricted {}
  says: an upgrade is gated by the access authority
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
- who: r-2be3be1d, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Turtle proxy at 0x2be3be1d8a556954320c2252df4f891f64699d50: ERC-1967 proxy to implementation
    0xe7d182...7fced7, initialized, with 1e27 TURTLE supply. Its seven-argument permit and delegateBySig recover
    the signer solely with ECDSA/ecrecover (ERC20PermitUpgradeable.sol lines 66-71; VotesUpgradeable.sol lines 159-184;
    ECDSA.sol line 148) and never check the signer''s code or call ERC-1271. Direct approve and delegate calls stay
    open. The separate bytes-signature permit overload uses SignatureChecker and sends accounts with code to ERC-1271,
    so the old row''s claim about that overload was corrected. A holder whose account takes real code loses the
    seven-argument permit and delegateBySig, while an EIP-7702 delegation keeps working. LOW -> INFORMATIONAL PQ-19,
    liveness. The proxy holds no ETH and has no fixed gas cap. The refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: the seven-argument permit and delegateBySig recover with ECDSA and use the recovered signer, direct approve and delegate work, the bytes-signature permit uses ERC-1271 via SignatureChecker, and proxy state matches the node."
  claims: "e617a0082dbfc9d72a120b18a582664723f0d8fbd74390dc757404ca47497516"
related: []
---

## What happens

The Turtle token lets a holder set an allowance with a signed permit or call approve, and delegate votes with delegateBySig or call delegate. A holder whose account takes real code loses the seven-argument permit and delegateBySig; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0xe7d1828964612d07831e250d2fa2a1d7727fced7#code) recovers the signer with ECDSA in the seven-argument permit and requires it to equal the holder; delegateBySig recovers the signer and delegates its votes.
- [approve](https://etherscan.io/address/0xe7d1828964612d07831e250d2fa2a1d7727fced7#code) sets the caller's own allowance and [delegate](https://etherscan.io/address/0xe7d1828964612d07831e250d2fa2a1d7727fced7#code) delegates the caller's own votes, without a signature.
- The [bytes-signature permit](https://etherscan.io/address/0xe7d1828964612d07831e250d2fa2a1d7727fced7#code) checks the owner's code first and asks accounts with code through ERC-1271, so it is not affected.

## Reviewer notes

### Mechanism

Turtle is an ERC-20 token behind an ERC-1967 proxy at 0x2be3...9d50 that delegates to the verified implementation at 0xe7d1...ced7. The seven-argument permit (ERC20PermitUpgradeable.sol, lines 49-72) hashes the EIP-712 struct with the owner's nonce, recovers the signer with ECDSA.recover (line 66, which calls ecrecover at ECDSA.sol line 148), requires the recovered address to equal the owner (line 67) and approves the spender (line 71). delegateBySig (VotesUpgradeable.sol, lines 166-185) recovers the signer with ECDSA.recover (line 177), checks the nonce and delegates the recovered signer's votes (line 184). Neither tests the signer's account code nor calls ERC-1271. Under EIP-8151 ecrecover returns no address once the recovered account has real code, so both functions revert for a holder whose account took real code; an EIP-7702 delegation still recovers. The same acts stay open by direct call: approve (ERC20Upgradeable.sol, lines 150-154) and delegate (VotesUpgradeable.sol, lines 158-161) take _msgSender(). The separate bytes-signature permit overload (Turtle.sol, lines 70-99) calls SignatureChecker.isValidSignatureNow (line 94), which sends accounts with code to ERC-1271 (SignatureChecker.sol, lines 23-28), so it is not affected. At the block the token is named Turtle with total supply 1e27 base units; initialize reverts InvalidInitialization; upgrades use upgradeToAndCall with _authorizeUpgrade restricted by authority 0xC936...dd4.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path in the seven-argument permit or delegateBySig: both call ECDSA.recover directly and never read the signer's code (ERC20PermitUpgradeable.sol lines 66-67; VotesUpgradeable.sol lines 177-184).
- Ruled out: every permit path lost: the bytes-signature permit overload tests the owner's code first and asks accounts with code through ERC-1271 (Turtle.sol line 94; SignatureChecker.sol lines 23-28), so it keeps working for them.
- Ruled out: funds or rights locked: approve and delegate are direct calls of the holder (ERC20Upgradeable.sol lines 150-153; VotesUpgradeable.sol lines 158-161), and eth_call shows both succeed at the block.
- Ruled out: an unused or uninitialized contract: name() is Turtle, totalSupply() is 1e27 and initialize reverts InvalidInitialization (0xf92ee8a9) at the block.
- Ruled out: another signed function: the verified source recovers a signature only in the two permit overloads and delegateBySig; ecrecover is called with all remaining gas (ECDSA.sol line 148), so no fixed-gas path exists.
- Ruled out: other copies: the row lists one other address running this code; nothing was read at it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
