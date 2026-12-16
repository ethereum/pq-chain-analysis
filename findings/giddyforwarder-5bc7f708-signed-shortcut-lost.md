---
id: giddyforwarder-5bc7f708-signed-shortcut-lost
format: 2
title: Signers whose accounts take real code lose relayed calls through this forwarder
status: confirmed
severity: INFORMATIONAL
justification: Only a signer moving to real code loses it; it can still call the target, and USDC asks it via ERC-1271.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5bc7f7089fe3776ef66874ce8750546be81b1eee'
  name: GiddyForwarder
  code: verified
  code_url: https://etherscan.io/address/0x5bc7f7089fe3776ef66874ce8750546be81b1eee#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell signers to call target contracts directly, not through this forwarder, once their accounts take real
  code.
evidence_level: source
checks:
- id: exec
  source: '0x5bc7f7089fe3776ef66874ce8750546be81b1eee'
  file: contracts/GiddyForwarder.sol
  lines:
  - 58
  - 59
  has: _verifySig(req, domainSeparator, requestTypeHash, suffixData, sig);
  says: execute verifies the signature, then the sender's nonce, before relaying
  for:
  - what
- id: rec
  source: '0x5bc7f7089fe3776ef66874ce8750546be81b1eee'
  file: contracts/GiddyForwarder.sol
  line: 139
  has: 'require(digest.recover(sig) == req.from, "FWD: signature mismatch");'
  says: the recovered signer must equal the request's from address
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0x5bc7f7089fe3776ef66874ce8750546be81b1eee'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 170
  - 172
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover precompile with all gas and fails on the zero address
  for:
  - evidence-1
  - justification
  - what
- id: append
  source: '0x5bc7f7089fe3776ef66874ce8750546be81b1eee'
  file: contracts/GiddyForwarder.sol
  line: 67
  has: bytes memory callData = abi.encodePacked(req.data, req.from);
  says: the forwarder appends the signer to the call data, so a trusting target treats it as the sender
  for:
  - action
  - what
- id: fwdcall
  source: '0x5bc7f7089fe3776ef66874ce8750546be81b1eee'
  file: contracts/GiddyForwarder.sol
  line: 70
  has: '(success,ret) = req.to.call{gas : req.gas, value : req.value}(callData);'
  says: the forwarder calls the target named in the request
  for:
  - what
- id: regdomain
  source: '0x5bc7f7089fe3776ef66874ce8750546be81b1eee'
  file: contracts/GiddyForwarder.sol
  line: 99
  has: function registerDomainSeparator(string calldata name, string calldata version) external override {
  says: anyone can register a domain separator; no access check
  for:
  - what
- id: code
  code: '0x5bc7f7089fe3776ef66874ce8750546be81b1eee'
  is: contract
  says: the forwarder has contract code at the block
  for:
  - notes
- id: typehash
  call: '0x5bc7f7089fe3776ef66874ce8750546be81b1eee'
  fn: typeHashes(bytes32)(bool)
  args:
  - '0x2510fc5e187085770200b027d9f2cc4b930768f3b2bd81daafb71ffeb53d21c4'
  is: 'true'
  says: the ForwardRequest type hash is registered
  for:
  - what
- id: domain
  call: '0x5bc7f7089fe3776ef66874ce8750546be81b1eee'
  fn: domains(bytes32)(bool)
  args:
  - '0xd9a6305579e2c5a3482da9777dbe7c448ff14b50894647d4e6b4971ac9b08e75'
  is: 'true'
  says: the domain 'GSN Relayed Transaction' version 2 for this forwarder is registered
  for:
  - what
- id: nonce
  call: '0x5bc7f7089fe3776ef66874ce8750546be81b1eee'
  fn: getNonce(address)(uint256)
  args:
  - '0xeab4d78aa32cca2db70f7c5df9cce274e570d9ee'
  is: '3'
  says: three signed requests of this signer passed verification here
  for:
  - notes
- id: no1271
  bytecode: '0x5bc7f7089fe3776ef66874ce8750546be81b1eee'
  has: 1626ba7e
  absent: true
  says: the code never uses the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no1271legacy
  bytecode: '0x5bc7f7089fe3776ef66874ce8750546be81b1eee'
  has: 20c13b0b
  absent: true
  says: nor the legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no1271shift
  bytecode: '0x5bc7f7089fe3776ef66874ce8750546be81b1eee'
  has: 0b135d3f
  absent: true
  says: nor the ERC-1271 selector in its shifted compiled form
  for:
  - evidence-1
  - what
- id: noowner
  selector: '0x5bc7f7089fe3776ef66874ce8750546be81b1eee'
  fn: owner()
  absent: true
  says: the forwarder has no owner function
  for:
  - what
- id: nopause
  selector: '0x5bc7f7089fe3776ef66874ce8750546be81b1eee'
  fn: paused()
  absent: true
  says: the forwarder has no pause state
  for:
  - what
- id: phimpl
  storage: '0x6b26757a96c46812ba58ce945eb2c932b159f390'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000006da4deadad30027c2c199a52a489a1b9b23d8d22'
  says: the target is a proxy of the code at 0x6da4...8d22
  for:
  - evidence-2
  - what
- id: trusted
  call: '0x6b26757a96c46812ba58ce945eb2c932b159f390'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0x5bc7f7089fe3776ef66874ce8750546be81b1eee'
  is: 'true'
  says: the target trusts this forwarder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: phpaused
  call: '0x6b26757a96c46812ba58ce945eb2c932b159f390'
  fn: paused()(bool)
  is: 'false'
  says: the target is not paused, so a direct call can run
  for:
  - what
- id: ph2771
  source: '0x6da4deadad30027c2c199a52a489a1b9b23d8d22'
  file: '@openzeppelin/contracts-upgradeable/metatx/ERC2771ContextUpgradeable.sol'
  lines:
  - 27
  - 35
  has: return super._msgSender();
  says: the target takes the appended sender only from the trusted forwarder, else its caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: phctx
  source: '0x6da4deadad30027c2c199a52a489a1b9b23d8d22'
  file: '@openzeppelin/contracts-upgradeable/utils/ContextUpgradeable.sol'
  line: 24
  has: return msg.sender;
  says: a direct call to the target acts as its caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: phsender
  source: '0x6da4deadad30027c2c199a52a489a1b9b23d8d22'
  file: contracts/PaperHandsEthereum.sol
  line: 54
  has: require(spender == address(this) && owner == _msgSender(), "Failed owner/spender check");
  says: transferUsdc acts for whoever _msgSender is, relayed or direct
  for:
  - evidence-2
- id: ph-usdc
  source: '0x6da4deadad30027c2c199a52a489a1b9b23d8d22'
  file: contracts/PaperHandsEthereum.sol
  line: 15
  has: address constant private USDC_TOKEN = 0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48;
  says: the target's token is USDC
  for:
  - notes
- id: ph-recv
  source: '0x6da4deadad30027c2c199a52a489a1b9b23d8d22'
  file: contracts/PaperHandsEthereum.sol
  line: 56
  has: IEIP3009(USDC_TOKEN).receiveWithAuthorization(owner, spender, value, validAfter, validBefore, nonce, v, r,
    s);
  says: the direct transfer still needs the owner's signed USDC authorization
  for:
  - justification
- id: usdc-impl
  storage: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: '0x00000000000000000000000043506849d7c04f9138d1a2050bbf3a0c054402dd'
  says: USDC runs implementation 0x4350...02dd at the block
  for:
  - justification
- id: usdc-vrs
  source: '0x43506849d7c04f9138d1a2050bbf3a0c054402dd'
  file: contracts/v2/FiatTokenV2.sol
  line: 134
  has: function receiveWithAuthorization(
  says: USDC's receiveWithAuthorization taking v, r, s
  for:
  - notes
- id: usdc-pack
  source: '0x43506849d7c04f9138d1a2050bbf3a0c054402dd'
  file: contracts/v2/EIP3009.sol
  line: 179
  has: abi.encodePacked(r, s, v)
  says: it packs v, r, s into one signature
  for:
  - notes
- id: usdc-check
  source: '0x43506849d7c04f9138d1a2050bbf3a0c054402dd'
  file: contracts/v2/EIP3009.sol
  line: 282
  has: SignatureChecker.isValidSignatureNow(
  says: and verifies it with SignatureChecker
  for:
  - justification
- id: usdc-1271
  source: '0x43506849d7c04f9138d1a2050bbf3a0c054402dd'
  file: contracts/util/SignatureChecker.sol
  lines:
  - 43
  - 46
  has: return isValidERC1271SignatureNow(signer, digest, signature);
  says: which asks ERC-1271 when the signer has code
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: reader-119, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): GiddyForwarder relays a call only when
    ECDSA recovers the account named in the request; the target also takes the signer''s direct call. Live: no owner
    or pause, request type and domain registered. Reader correction after the refuter was unsure: the direct transfer
    still needs the owner''s USDC receiveWithAuthorization, so the card now reads USDC''s implementation at the
    block and shows it verifies through SignatureChecker, which asks ERC-1271 when the signer has code; it also
    states the path is live. The card check accepted the corrected card.'
- who: "reader-119"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute requires ecrecover(digest)==req.from (GiddyForwarder.sol 58, 139), no ERC-1271; target uses msg.sender on direct calls (ERC2771Context 27-35); USDC asks ERC-1271 for code (SignatureChecker 43-46)"
  claims: "e62d1aed91b23a5b4c970b16df986169e6e146ca408f770f7cc5a0f0eb5459ea"
related: []
---

## What happens

This forwarder relays a call to a target when the account named in the request signed it with ECDSA. An account that moves to real code loses this path; an EIP-7702 delegation keeps working. The path is live: no owner or pause, and a contract it relays to also takes direct calls from the signer.

## Evidence

- [_verifySig](https://etherscan.io/address/0x5bc7f7089fe3776ef66874ce8750546be81b1eee#code) requires the ECDSA-recovered signer to equal the request's from address; no ERC-1271 path exists.
- A [target contract](https://etherscan.io/address/0x6b26757a96c46812ba58ce945eb2c932b159f390#code) trusts this forwarder and takes its caller as the sender when called directly.

## Reviewer notes

### Mechanism

execute (GiddyForwarder.sol 48-77) calls _verifySig (124-140): the domain separator and request type hash must be registered (133-134), and the EIP-712 digest recovered with OpenZeppelin ECDSA (Solidity ecrecover with all gas, reverting on the zero address, ECDSA.sol 170-172) must equal req.from (139). It then checks the sender's nonce (85) and validUntil (61), and calls req.to with req.from appended (67, 70), the ERC-2771 convention. Anyone can register a domain or a request type (88, 99; no modifier). The constructor registered the ForwardRequest type and the domain 'GSN Relayed Transaction' version 2 was registered later; both read true at the block. Under EIP-8151 a req.from with real code recovers nothing and execute reverts. The target 0x6b26...f390 is a proxy of 0x6da4...8d22, whose isTrustedForwarder(this forwarder) is true; its _msgSender takes the appended address only from the trusted forwarder, else msg.sender (ERC2771ContextUpgradeable.sol 27-35, ContextUpgradeable.sol 24), and transferUsdc requires the USDC authorization's owner to be _msgSender (PaperHandsEthereum.sol 54), so the signer can send it directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: _verifySig compares the recovered address only (line 139), and neither 0x1626ba7e, 0x20c13b0b nor 0x0b135d3f is in the runtime code.
- Ruled out: a break with nobody migrating: recovery is Solidity ecrecover with all gas (ECDSA.sol 170), no fixed gas amount.
- Ruled out: a signature rechecked later: the signature is checked in the same call that uses it.
- Ruled out: a closed or dormant path: the forwarder has no owner or pause, the type hash and the domain used by its relayed calls are registered, and anyone can register more (lines 88-115).
- Ruled out: a lost exit: the forwarder has no balance accounting; ETH sent with a request is forwarded to the target and any rest goes back to req.from (lines 70-74), reached only after a valid signature.
- Ruled out: an unused implementation: a domain for this address is registered in its own storage, and a signer's nonce here shows relayed requests that passed verification at this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
