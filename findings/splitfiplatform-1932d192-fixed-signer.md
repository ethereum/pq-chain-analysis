---
id: splitfiplatform-1932d192-fixed-signer
format: 2
title: SplitFiPlatform's fixed signing key stops counting once it takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, deal makers lose the discount or sale approval and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1932d192ef0380e28048e6b178e223a65f756385'
  name: SplitFiPlatform
  code: verified
  code_url: https://etherscan.io/address/0x1932d192ef0380e28048e6b178e223a65f756385#code
  copies: 2
  family: '6d7710f388002840006e4948d9795d77'
  upgradeable: 'no'
  admin: '0xe8556c158ee04d3883d961c9b6e9e5d69c681857'
value:
  usd: 0
  whose: mixed
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signing key's account free of real code, or deploy a new contract with another key and move to
  it before that account migrates.
evidence_level: source
checks:
- id: const-signer
  source: '0x1932d192ef0380e28048e6b178e223a65f756385'
  file: src/SplitFiPlatform.sol
  line: 20
  has: address private constant signer = 0x1729072a82a6C331fF8A5eB38dC01E937EA1cc36;
  says: the trusted signer is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - upgradeable
  - what
- id: contract-decl
  source: '0x1932d192ef0380e28048e6b178e223a65f756385'
  file: src/SplitFiPlatform.sol
  line: 11
  has: contract SplitFiPlatform is Ownable2Step, ReentrancyGuard {
  says: the contract inherits no proxy or upgrade logic
  for:
  - justification
  - upgradeable
- id: open-optional
  source: '0x1932d192ef0380e28048e6b178e223a65f756385'
  file: src/SplitFiPlatform.sol
  line: 255
  has: if (signature.length > 0) {
  says: openPosition checks the signature only when one is given
  for:
  - evidence-1
  - what
- id: open-sig
  source: '0x1932d192ef0380e28048e6b178e223a65f756385'
  file: src/SplitFiPlatform.sol
  line: 269
  has: require(SignerVerification.isMessageVerified(signer, signature, message), "Signature is wrong");
  says: openPosition requires the constant signer's signature for the referral terms
  for:
  - evidence-1
  - what
- id: sell-sig
  source: '0x1932d192ef0380e28048e6b178e223a65f756385'
  file: src/SplitFiPlatform.sol
  line: 451
  has: require(SignerVerification.isMessageVerified(signer, signature, message), "Signature is wrong");
  says: sellPosition requires the constant signer's signature
  for:
  - evidence-1
  - what
- id: oracle-comment
  source: '0x1932d192ef0380e28048e6b178e223a65f756385'
  file: src/SplitFiPlatform.sol
  line: 428
  has: '@param signature Oracle signature for price verification'
  says: the signature comes from the platform's oracle, not the user
  for:
  - action
- id: open-approve
  source: '0x1932d192ef0380e28048e6b178e223a65f756385'
  file: src/SplitFiPlatform.sol
  lines:
  - 292
  - 295
  has: usdc.approve(COW_VAULT_RELAYER, _stableAmount);
  says: a deal is funded with the contract's own USDC
  for:
  - whose
- id: repay-collateral
  source: '0x1932d192ef0380e28048e6b178e223a65f756385'
  file: src/SplitFiPlatform.sol
  line: 378
  has: IERC20(deal.token).safeTransfer(deal.user, tokensToTransfer);
  says: the collateral it holds goes to the deal's user
  for:
  - whose
- id: lib-compare
  source: '0x1932d192ef0380e28048e6b178e223a65f756385'
  file: src/libs/SignerVerifiation.sol
  line: 12
  has: return recoverSigner(getPrefixedHashMessage(concatenatedParams), signature) == signer;
  says: the library compares the recovered address with the expected signer
  for:
  - evidence-2
  - justification
  - what
- id: lib-ecrecover-src
  source: '0x1932d192ef0380e28048e6b178e223a65f756385'
  file: src/libs/SignerVerifiation.sol
  line: 27
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the library recovers with ecrecover alone
  for:
  - evidence-2
  - justification
  - what
- id: lib-call
  bytecode: '0x1932d192ef0380e28048e6b178e223a65f756385'
  has: 73ac57c04898680057df28f58201472fb638c15e435af4
  says: the contract delegate-calls the fixed library 0xac57…5e43 with all gas
  for:
  - evidence-2
  - upgradeable
  - what
- id: no-1271
  bytecode: '0x1932d192ef0380e28048e6b178e223a65f756385'
  has: 1626ba7e
  absent: true
  says: the contract holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-lib
  bytecode: '0xac57c04898680057df28f58201472fb638c15e43'
  has: 1626ba7e
  absent: true
  says: the library holds no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0x1729072a82a6c331ff8a5eb38dc01e937ea1cc36'
  is: empty
  says: the signing key's account has no code
  for:
  - action
  - evidence-3
- id: signer-nonce
  nonce: '0x1729072a82a6c331ff8a5eb38dc01e937ea1cc36'
  is: 0
  says: the signing key's account has sent no transaction
  for:
  - evidence-3
- id: deal-count
  call: '0x1932d192ef0380e28048e6b178e223a65f756385'
  fn: nextDealId()(uint256)
  is: '0'
  says: no deal has been opened
  for:
  - what
- id: usdc-bal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1932d192ef0380e28048e6b178e223a65f756385'
  is: '0'
  says: the contract holds no USDC
  for:
  - what
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1932d192ef0380e28048e6b178e223a65f756385'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: "who-sends"
  source: "0x1932d192ef0380e28048e6b178e223a65f756385"
  file: "src/SplitFiPlatform.sol"
  line: 261
  has: "_addressToString(msg.sender),"
  says: "openPosition acts for its sender: deal makers send it with the signature"
  for:
  - what
  - justification
  - notes
- id: "way-out"
  source: "0x1932d192ef0380e28048e6b178e223a65f756385"
  file: "src/SplitFiPlatform.sol"
  lines: [384, 418]
  has: "function repayFullDebt(uint256 _dealId) external nonReentrant {"
  says: "a deal maker gets its tokens by paying off the deal, without a signature"
  for:
  - what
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
- who: r-1932d192-2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: SplitFiPlatform (source verified after the first author''s bytecode reading; redone from source):
    one signing key fixed as a constant is checked by a custom SignerVerification library with plain ecrecover,
    no ERC-1271, for the optional referral discount in openPosition and every sellPosition. No direct call does
    the same act, so moved from PQ-19 to PQ-17, issue fixed-signer, INFORMATIONAL; a new deployment is the only
    fix. Dormant: no deal opened, holds nothing. Refuter agrees; verify_card accepted.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer is a source constant checked in openPosition (optional) and sellPosition (const-signer, open-sig, sell-sig); the library uses ecrecover with no ERC-1271 (lib-ecrecover-src, no-1271-lib)"
  claims: "ecb954112c43660217b93e44ebcb3b6a6fe523104aaa12c3e05a581d1fa9c413"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Constant platform signer tied in the source line, codeless; no deal opened, nothing held; a deal maker repays without a signature (checked): a path out; INFORMATIONAL and third-party hold"
  claims: "97c142436e389a7f4fa069de31cb7a918c7d4e513c47aad1ebd6d7b249700578"
related: []
---

## What happens

This deal contract checks one ECDSA key fixed in its code: for a referral discount when a deal opens, and to approve each sale of a deal. If that key's account takes real code, both stop. Deal makers cannot make it vouch; an EIP-7702 delegation keeps working. It has opened no deal and holds nothing.

## Evidence

- [The verified source](https://etherscan.io/address/0x1932d192ef0380e28048e6b178e223a65f756385#code) fixes the signer as a constant and requires its signature in openPosition, when one is given, and in sellPosition.
- [Its SignerVerification library](https://etherscan.io/address/0x1932d192ef0380e28048e6b178e223a65f756385#code) recovers with ecrecover and compares the result with the signer; it has no ERC-1271 call.
- [The key's account](https://etherscan.io/address/0x1729072a82a6c331ff8a5eb38dc01e937ea1cc36) has no code and has sent no transaction.

## Reviewer notes

### Mechanism

openPosition (SplitFiPlatform.sol 230-335): when a signature is given (line 255), it builds a text message of the caller, referral rate, expiry, referral address and link type, and requires SignerVerification.isMessageVerified(signer, signature, message) (line 269); a pass grants the referral discount and credits referral rewards. Without a signature the deal opens with no discount. sellPosition (430-485) always requires the same check (line 451) over the price, the deal's token and the expiry, then approves the collateral to the CoW vault relayer and pays any profit to the deal's user. signer is a private constant (line 20). The linked library (deployed at 0xac57…5e43, delegate-called with all gas) prefixes the message with the Ethereum signed message header and returns ecrecover(...) == signer (SignerVerifiation.sol lines 12, 27). It is a custom library, not OpenZeppelin or Solady: ECDSA only, no ERC-1271 and no code check. State at block 26,438,999: nextDealId is 0, the contract holds 0 USDC and 0 ETH, so openPosition reverts on its balance check (line 293) until someone funds it, and sellPosition has no deal to act on: the signed paths are dormant, not closed. The key 0x1729…cc36 has no code and nonce 0. Amended text: deal makers need the key's signature and lose the discount or sale approval when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Their way out needs no signature of it: repayFullDebt gives a deal maker its tokens.

### Checks

- Header facts: this address alone, at block 26,438,999; 18 addresses run this code.
- Ruled out: an ERC-1271 or code-first check: the custom SignerVerification library (not OpenZeppelin or Solady) calls ecrecover only (lines 25-28), and neither the contract's nor the library's runtime code holds the isValidSignature selector.
- Ruled out: a signed shortcut beside a direct call for the key holder: the key is the platform's, and no function lets it approve a sale or a referral discount by calling directly; deal holders keep makePayment and repayFullDebt, and openPosition without a signature, but those are not the key holder's act.
- Ruled out: a replaceable key: signer is a constant, the contract is no proxy, and the owner has no setter for it; the only delegate-call goes to the fixed library.
- Ruled out: a rated finding: each signature is checked in the same call that uses it, so nobody acts on it before an on-chain check; the library gives ecrecover all gas, so no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
