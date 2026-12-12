---
id: sponsoredcctpdstperiphery-de589398-rotate-signer-before-migrating
format: 2
title: Sponsored CCTP quotes stop if the quote signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the quote signer moves to real code; the admin can replace the key with setSigner
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xde589398a3fe1dcca80c12053a14811f3e4033f4'
  name: SponsoredCCTPDstPeriphery
  code: verified
  code_url: https://etherscan.io/address/0xde589398a3fe1dcca80c12053a14811f3e4033f4#code
  copies: 1
value:
  usd: 2
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the quote signer with setSigner before its account moves to real code, unless that code answers
  ERC-1271.
evidence_level: source
checks:
- id: validate
  source: '0xde589398a3fe1dcca80c12053a14811f3e4033f4'
  file: contracts/periphery/mintburn/sponsored-cctp/SponsoredCCTPDstPeriphery.sol
  line: 254
  has: if (!SponsoredCCTPQuoteLib.validateSignature($.signer, quote, signature)) {
  says: receiveMessage checks the quote signature against the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: revert
  source: '0xde589398a3fe1dcca80c12053a14811f3e4033f4'
  file: contracts/periphery/mintburn/sponsored-cctp/SponsoredCCTPDstPeriphery.sol
  line: 255
  has: revert InvalidSignature();
  says: a quote that fails the check reverts the delivery
  for:
  - evidence-1
  - what
- id: quotelib
  source: '0xde589398a3fe1dcca80c12053a14811f3e4033f4'
  file: contracts/libraries/SponsoredCCTPQuoteLib.sol
  line: 201
  has: return SignatureChecker.isValidSignatureNow(signer, typedDataHash, signature);
  says: the quote hash is checked with SignatureChecker
  for:
  - evidence-1
  - what
- id: checker-v4
  source: '0xde589398a3fe1dcca80c12053a14811f3e4033f4'
  file: node_modules/@openzeppelin/contracts-v4/utils/cryptography/SignatureChecker.sol
  line: 2
  has: last updated v4.9.0
  says: the library is OpenZeppelin 4.9.0
  for:
  - notes
- id: ec-first
  source: '0xde589398a3fe1dcca80c12053a14811f3e4033f4'
  file: node_modules/@openzeppelin/contracts-v4/utils/cryptography/SignatureChecker.sol
  lines:
  - 25
  - 27
  has: (error == ECDSA.RecoverError.NoError && recovered == signer) ||
  says: an ECDSA recovery equal to the signer is accepted first
  for:
  - justification
  - what
- id: erc1271-fallback
  source: '0xde589398a3fe1dcca80c12053a14811f3e4033f4'
  file: node_modules/@openzeppelin/contracts-v4/utils/cryptography/SignatureChecker.sol
  line: 28
  has: isValidERC1271SignatureNow(signer, hash, signature);
  says: otherwise the signer is asked through ERC-1271, which only code that answers isValidSignature passes
  for:
  - action
  - what
- id: erc1271-in-code
  bytecode: '0xde589398a3fe1dcca80c12053a14811f3e4033f4'
  has: 630b135d3f60e11b
  says: the ERC-1271 selector 0x1626ba7e is built in the runtime code
  for:
  - notes
- id: setsigner-src
  source: '0xde589398a3fe1dcca80c12053a14811f3e4033f4'
  file: contracts/periphery/mintburn/sponsored-cctp/SponsoredCCTPDstPeriphery.sol
  lines:
  - 107
  - 108
  has: function setSigner(address _signer) external nonReentrant onlyRole(DEFAULT_ADMIN_ROLE) {
  says: setSigner, for the admin role only, replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsigner-sel
  selector: '0xde589398a3fe1dcca80c12053a14811f3e4033f4'
  fn: setSigner(address)
  says: setSigner is in the runtime code
  for:
  - notes
- id: signer
  call: '0xde589398a3fe1dcca80c12053a14811f3e4033f4'
  fn: signer()(address)
  args: []
  is: '0xddb199ca909901299adcab370c3c8212cea80afe'
  says: the stored quote signer at the block
  for:
  - what
- id: signer-code
  code: '0xddb199ca909901299adcab370c3c8212cea80afe'
  is: empty
  says: the quote signer has no code at the block
  for:
  - justification
- id: signer-not-admin
  call: '0xde589398a3fe1dcca80c12053a14811f3e4033f4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xddb199ca909901299adcab370c3c8212cea80afe'
  is: 'false'
  says: the quote signer does not hold the admin role
  for:
  - notes
- id: emergency
  source: '0xde589398a3fe1dcca80c12053a14811f3e4033f4'
  file: contracts/periphery/mintburn/sponsored-cctp/SponsoredCCTPDstPeriphery.sol
  lines:
  - 126
  - 129
  has: onlyRole(PERMISSIONED_BOT_ROLE)
  says: emergencyReceiveMessage takes no quote signature and is for the permissioned bot role
  for:
  - evidence-2
- id: emergency-pay
  source: '0xde589398a3fe1dcca80c12053a14811f3e4033f4'
  file: contracts/periphery/mintburn/sponsored-cctp/SponsoredCCTPDstPeriphery.sol
  line: 149
  has: IERC20Metadata(baseToken).safeTransfer(quote.finalRecipient.toAddress(), quote.amount - feeExecuted);
  says: the emergency path pays the transfer's final recipient
  for:
  - evidence-2
- id: recipient
  source: '0xde589398a3fe1dcca80c12053a14811f3e4033f4'
  file: contracts/periphery/mintburn/sponsored-cctp/SponsoredCCTPDstPeriphery.sol
  line: 200
  has: 'finalRecipient: quote.finalRecipient.toAddress(),'
  says: the delivered funds go to each transfer's final recipient, the users
  for:
  - notes
- id: tx
  tx: '0xdf63fa1c8ec1c4954c9d15711aa1d2f82da4cf304de631717ab43e4589c31f8c'
  to: '0xde589398a3fe1dcca80c12053a14811f3e4033f4'
  ok: true
  says: a successful call to this contract (receiveMessage, selector 0x1b1062b8)
  for:
  - evidence-3
- id: bot
  call: '0xde589398a3fe1dcca80c12053a14811f3e4033f4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x5300fde95a5e446527bf6aa7c91bd6661bef5398afc77061d9bc87efb80b7ef6'
  - '0x708704d33ace3dafbed28f150a56ce9d124b1ef8'
  is: 'true'
  says: that transaction's sender holds PERMISSIONED_BOT_ROLE
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xde589398a3fe1dcca80c12053a14811f3e4033f4'
  is: '1999740'
  says: the contract holds about 2 USDC
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-de589398-b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the $2 USDC held is the leftover of the team''s own test delivery (final recipient = deployer
    and former admin 0x9a8f92a8…), so whose is operator (or not established), not users; activity: the card should
    state the contract is dormant: no call in the 90 days to the block, last delivery found 2026-04-30 (block 24,995,243),
    still restartable since receiveMessage is open and a 3-of-5 Safe holds the admin role (the card was edited after
    this answer)'
- who: reader-51, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a PQ-17 migration notice, INFORMATIONAL, written by a second author after a redo, with one
    reader''s correction. SponsoredCCTPDstPeriphery 0xde589398 checks the stored quote signer 0xddb1..0afe through
    OpenZeppelin 4.9.0 SignatureChecker, which tries ECDSA first and asks ERC-1271 only when that fails, so if the
    signer''s account moves to code that does not answer ERC-1271, receiveMessage reverts; the admin (a live 3-of-5
    Safe, per the second refuter) can replace the key with setSigner first. The first author''s removal was sent
    back on the first refuter''s objection. The second refuter objected that whose was not users: the USDC held
    is left over from one delivery to the contract''s deployer and former admin; the reader set whose to not established.
    Its point that the contract is dormant has no re-runnable check, so the card does not state it. Project left
    out.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: receiveMessage reverts InvalidSignature unless the stored signer recovers or answers ERC-1271 (SponsoredCCTPDstPeriphery.sol:254-255, QuoteLib:201); admin setSigner (107-108) rotates it"
  claims: "033e32c608e5273ed69fd4b15ec6daec4d01c495da2b8a15644979444bb502e6"
related: [sponsoredoftsrcperiphery-c80b2674-rotate-signer-before-migrating]
---

## What happens

This contract delivers CCTP transfers by receiveMessage only with a quote signed by one stored key, checked with ECDSA first. If that key's account moves to real code that does not answer ERC-1271, those deliveries revert until the admin replaces the key; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0xde589398a3fe1dcca80c12053a14811f3e4033f4#code) checks each quote against the stored signer and reverts with InvalidSignature if it fails.
- Admin-only [setSigner](https://etherscan.io/address/0xde589398a3fe1dcca80c12053a14811f3e4033f4#code) replaces the key; a permissioned bot's emergencyReceiveMessage delivers a transfer without a quote.
- A [real delivery](https://etherscan.io/tx/0xdf63fa1c8ec1c4954c9d15711aa1d2f82da4cf304de631717ab43e4589c31f8c) through receiveMessage, sent by a permissioned bot.

## Reviewer notes

### Mechanism

receiveMessage (SponsoredCCTPDstPeriphery lines 166-230) has the CCTP transmitter mint USDC here, decodes the quote and calls _validateQuoteOrRevert (lines 248-265), which checks the signature against the stored signer (line 254) and reverts InvalidSignature (line 255). The library hashes the quote and calls OpenZeppelin 4.9.0 SignatureChecker.isValidSignatureNow (QuoteLib line 201), which accepts an ECDSA recovery equal to the signer and otherwise asks the signer through ERC-1271 (lines 24-28). Under EIP-8151 a signer with real code no longer recovers, so its quotes pass only if its new code answers isValidSignature for the quote hash. A revert also undoes the transmitter's receive, so the message stays unconsumed; emergencyReceiveMessage (PERMISSIONED_BOT_ROLE, lines 126-157) can then pay the final recipient without sponsorship. setSigner (DEFAULT_ADMIN_ROLE, lines 107-109) replaces the key. At the block the signer has no code and does not hold the admin role; the contract holds about 2 USDC.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A removal because ERC-1271 is asked: OpenZeppelin 4.9.0 tries ECDSA first and asks ERC-1271 only as a fallback (SignatureChecker lines 2, 24-28), so a signer whose new code does not answer ERC-1271 is refused.
- Ruled out: Something that breaks with nobody migrating: the signer has no code at the block, so ECDSA still returns it under EIP-8151; the recovery forwards all gas (ECDSA line 139), no fixed gas amount.
- Ruled out: Other recoveries: emergencyReceiveMessage needs PERMISSIONED_BOT_ROLE and no signature; the HyperCore module reached by delegatecall has no recovery in its source.
- Ruled out: A signed quote rechecked later: each quote is consumed once with its nonce (lines 257-264), so this is a notice, not a rated finding.
- Ruled out: Copies and proxies: the dossier lists no copies and no proxies pointing here.

### Questions

- Who holds DEFAULT_ADMIN_ROLE at block 26,438,999? The constructor grants it to the deployer (line 75) and the role is not enumerable; only RoleGranted/RoleRevoked logs of this address show it. The quote signer does not hold it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
