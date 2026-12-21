---
id: counter-bf13ec37-rotate-signer-before-migrating
format: 2
title: Dormant Counter payments stop if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Dormant signed payments stop if the signer's account takes real code; the owner can replace the key
  with setSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf13ec375e4d29bc86b54d99c1f66c9a5147cc26'
  name: Counter
  code: verified
  code_url: https://etherscan.io/address/0xbf13ec375e4d29bc86b54d99c1f66c9a5147cc26#code
  copies: 2
  family: 32060482b2e6eb36bc460b58434edcde
  upgradeable: 'no'
  admin: '0xcbdcfd2b5249c3e30af4bf4da73fb03ab213ae79'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer key with setSigner before its account takes real code, and have the owner call SBT.setOperator
  to reopen payments.
evidence_level: source
checks:
- id: recover
  source: '0xbf13ec375e4d29bc86b54d99c1f66c9a5147cc26'
  file: Counter.sol
  line: 2281
  has: require(ECDSA.recover(dataHash, v, r, s) == signer, "illegal request");
  says: pay recovers the order signature with ECDSA and requires it to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xbf13ec375e4d29bc86b54d99c1f66c9a5147cc26'
  file: Counter.sol
  line: 643
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers through the ecrecover precompile with no gas cap
  for:
  - evidence-1
  - what
- id: invalid
  source: '0xbf13ec375e4d29bc86b54d99c1f66c9a5147cc26'
  file: Counter.sol
  lines:
  - 644
  - 646
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature, bytes32(0)); }
  says: an empty recovery is treated as an invalid signature
  for:
  - justification
  - what
- id: throw
  source: '0xbf13ec375e4d29bc86b54d99c1f66c9a5147cc26'
  file: Counter.sol
  line: 668
  has: revert ECDSAInvalidSignature();
  says: a failed recovery reverts the whole pay call
  for:
  - justification
  - what
- id: setsigner
  source: '0xbf13ec375e4d29bc86b54d99c1f66c9a5147cc26'
  file: Counter.sol
  lines:
  - 2267
  - 2271
  has: function setSigner(address _signer) external onlyOwner{ require(_signer != address(0), "bad address"); emit
    SetSigner(signer, _signer); signer = _signer; }
  says: setSigner replaces the stored signer and only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercheck
  source: '0xbf13ec375e4d29bc86b54d99c1f66c9a5147cc26'
  file: Counter.sol
  lines:
  - 466
  - 469
  has: if (owner() != _msgSender()) { revert OwnableUnauthorizedAccount(_msgSender()); }
  says: onlyOwner checks the caller against the stored owner
  for:
  - evidence-2
- id: accept-check
  source: '0xbf13ec375e4d29bc86b54d99c1f66c9a5147cc26'
  file: Counter.sol
  line: 2283
  has: require(acceptTokens[_paymentToken], "unsupported token");
  says: only a payment token the owner marked accepted can be used
  for:
  - what
- id: setaccept
  source: '0xbf13ec375e4d29bc86b54d99c1f66c9a5147cc26'
  file: Counter.sol
  lines:
  - 2262
  - 2265
  has: function setAcceptToken(address _token, bool _accepted) external onlyOwner{ emit SetAcceptToken(_token, _accepted);
    acceptTokens[_token] = _accepted; }
  says: the owner can enable or disable a payment token at any time
  for:
  - notes
- id: payout-eth
  source: '0xbf13ec375e4d29bc86b54d99c1f66c9a5147cc26'
  file: Counter.sol
  line: 2289
  has: payable(finance).transfer(msg.value);
  says: an ETH payment is forwarded to finance
  for:
  - what
- id: payout-token
  source: '0xbf13ec375e4d29bc86b54d99c1f66c9a5147cc26'
  file: Counter.sol
  line: 2292
  has: IERC20(_paymentToken).safeTransferFrom(msg.sender, finance, _value);
  says: a token payment is sent from the buyer to finance
  for:
  - what
- id: mint
  source: '0xbf13ec375e4d29bc86b54d99c1f66c9a5147cc26'
  file: Counter.sol
  line: 2299
  has: SBT(sbt).mint(_msgSender(), _tokenId, _quantity);
  says: a successful pay mints an SBT to the caller
  for:
  - notes
- id: pay-bad-sig
  call: '0xbf13ec375e4d29bc86b54d99c1f66c9a5147cc26'
  data: '0x06ba2729000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b11111111111111111111111111111111111111111111111111111111111111112222222222222222222222222222222222222222222222222222222222222222'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: '0xf645eedf'
  says: a pay call with an invalid signature reverts in the ECDSA recovery
  for:
  - what
- id: finance
  call: '0xbf13ec375e4d29bc86b54d99c1f66c9a5147cc26'
  fn: finance()(address)
  is: '0xb1d5b285bfced1edce57bbccce53b871374bc082'
  says: the contract has a finance address set at the block
  for:
  - notes
- id: sbt
  call: '0xbf13ec375e4d29bc86b54d99c1f66c9a5147cc26'
  fn: sbt()(address)
  is: '0x7c53f45490b92ab57026bf8890e8dd4ee0f13cf0'
  says: the contract has an SBT contract address set at the block
  for:
  - evidence-3
  - what
- id: eth-accepted
  call: '0xbf13ec375e4d29bc86b54d99c1f66c9a5147cc26'
  fn: acceptTokens(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: the ETH payment branch is disabled at the block
  for:
  - notes
- id: signer
  call: '0xbf13ec375e4d29bc86b54d99c1f66c9a5147cc26'
  fn: signer()(address)
  is: '0xbe4ddeca0a0193b8495840b541f77bf280ce2c48'
  says: the signer the contract stores at the block
  for:
  - what
- id: signer-eoa
  code: '0xbe4ddeca0a0193b8495840b541f77bf280ce2c48'
  is: empty
  says: the signer account holds no code at the block
  for:
  - evidence-1
- id: owner
  call: '0xbf13ec375e4d29bc86b54d99c1f66c9a5147cc26'
  fn: owner()(address)
  is: '0xcbdcfd2b5249c3e30af4bf4da73fb03ab213ae79'
  says: the owner that can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0xcbdcfd2b5249c3e30af4bf4da73fb03ab213ae79'
  is: empty
  says: the owner account holds no code at the block
  for:
  - evidence-2
  - what
- id: owner-nonce
  nonce: '0xcbdcfd2b5249c3e30af4bf4da73fb03ab213ae79'
  min: 1
  says: the owner is a live account that has sent transactions
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-can-rotate
  call: '0xbf13ec375e4d29bc86b54d99c1f66c9a5147cc26'
  fn: setSigner(address)()
  args:
  - '0xbe4ddeca0a0193b8495840b541f77bf280ce2c48'
  from: '0xcbdcfd2b5249c3e30af4bf4da73fb03ab213ae79'
  reverts: false
  is: 0x
  says: a setSigner call from the owner succeeds, so the owner can replace the key
  for:
  - action
  - justification
  - what
- id: owner-guard
  call: '0xbf13ec375e4d29bc86b54d99c1f66c9a5147cc26'
  fn: setSigner(address)
  args:
  - '0xbe4ddeca0a0193b8495840b541f77bf280ce2c48'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x118cdaa7'
  says: setSigner reverts OwnableUnauthorizedAccount for a non-owner
  for:
  - notes
- id: erc1271
  bytecode: '0xbf13ec375e4d29bc86b54d99c1f66c9a5147cc26'
  has: '0x1626ba7e'
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: sbt-operator
  call: '0x7c53f45490b92ab57026bf8890e8dd4ee0f13cf0'
  fn: operators(address)(bool)
  args:
  - '0xbf13ec375e4d29bc86b54d99c1f66c9a5147cc26'
  is: false
  says: the SBT does not list Counter as an operator at the block
  for:
  - evidence-3
  - justification
  - what
- id: sbt-mint-denied
  call: '0x7c53f45490b92ab57026bf8890e8dd4ee0f13cf0'
  fn: mint(address,uint256,uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 1
  from: '0xbf13ec375e4d29bc86b54d99c1f66c9a5147cc26'
  reverts_with: no permission
  says: the SBT's mint reverts no permission when Counter calls it
  for:
  - evidence-3
  - what
- id: sbt-owner
  call: '0x7c53f45490b92ab57026bf8890e8dd4ee0f13cf0'
  fn: owner()(address)
  is: '0xcbdcfd2b5249c3e30af4bf4da73fb03ab213ae79'
  says: the SBT's owner is the same account as Counter's owner
  for:
  - evidence-3
  - what
- id: sbt-setoperator
  call: '0x7c53f45490b92ab57026bf8890e8dd4ee0f13cf0'
  fn: setOperator(address,bool)()
  args:
  - '0xbf13ec375e4d29bc86b54d99c1f66c9a5147cc26'
  - true
  from: '0xcbdcfd2b5249c3e30af4bf4da73fb03ab213ae79'
  reverts: false
  is: 0x
  says: the owner can enable Counter as an SBT operator with setOperator
  for:
  - action
  - evidence-3
  - justification
  - what
- id: pay-reverts
  call: '0xbf13ec375e4d29bc86b54d99c1f66c9a5147cc26'
  data: '0x06ba27290000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c3b07adb9b0a309a1d933a81046d9535700372a6d2e18c5e7e45ccc2af22f820b6dc93078f74fe9c24d7576dc4cb2564941695ef20b050447d650d0c998bee5a3'
  from: '0xcbdcfd2b5249c3e30af4bf4da73fb03ab213ae79'
  reverts_with: no permission
  override:
    '0xbf13ec375e4d29bc86b54d99c1f66c9a5147cc26':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x00000000000000000000000085add4fa26a0641bf7431bbca1d65c5ea128b53b'
        '0x9d03584d7a1e892b077b4f9dcddee4f9226a9064e51b0ffa5a0ece5cba7e42a1': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0x00000000000000000000000000000000000000aa':
      code: '0x600160005260206000f3'
  says: with the signer slot set to a fresh key and an accepted token whose transfer succeeds, pay still reverts
    no permission at the SBT mint
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-bf13ec37, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: every pay reverts at SBT(sbt).mint (Counter.sol 2299) because Counter is not an operator
    of the SBT (operators(Counter) is false), so no payment is forwarded today; the card must state that the signed
    path is dormant.; what-2: ''every pay reverts until then'' and ''an EIP-7702 delegation keeps working'' imply
    pay works now; it already reverts at the SBT mint, and the same owner can reopen it with SBT.setOperator(Counter,
    true).; justification and title: ''payments stop'' reads as if payments r (the card was edited after this answer)'
- who: reader-130, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): Counter''s pay recovers an order signature
    with ECDSA and requires it to equal the stored signer; setSigner is onlyOwner and the owner is a live EOA (no
    code, nonce 7) who can replace the key. At block 26,438,999 the signed path is dormant: pay reverts at SBT(sbt).mint
    because Counter is not an operator of the SBT 0x7c53f454... (operators(Counter) false, mint reverts ''no permission''),
    so no payment is forwarded today. The SBT''s owner is the same live owner, and setOperator(Counter, true) succeeds,
    reopening the path; the ETH branch is disabled but setAcceptToken can enable tokens. Refuter disagreed and all
    objections were resolved: title/justification/what now state the dormancy and name SBT.setOperator; action includes
    reopening with setOperator; evidence-3 and checks for SBT operator/owner/setOperator/pay reverts added; mechanism/ruled_out
    updated. Refuter-before-edit kept; no other correction.'
- who: "reader-130"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and reads show pay recovers ECDSA signer, path dormant because SBT operator false and mint reverts, owner can setSigner and SBT.setOperator; no ERC-1271."
  claims: "1e2da5b1e499d2121c999fe5680de9fb5982622ca46e977f937c6a55a808c6cb"
related: []
---

## What happens

Counter checks orders with an ECDSA signature recovered to its stored signer. The path is dormant: pay reverts at the SBT mint because Counter is not an SBT operator; the owner can reopen it with SBT.setOperator. If the signer takes real code, pay reverts until setSigner; a 7702 delegation works.

## Evidence

- [Counter's code](https://etherscan.io/address/0xbf13ec375e4d29bc86b54d99c1f66c9a5147cc26#code) recovers order signatures with ECDSA and requires the result to equal the stored signer, an account with no code.
- [The contract](https://etherscan.io/address/0xbf13ec375e4d29bc86b54d99c1f66c9a5147cc26#code) lets only its owner replace the signer with setSigner; the owner has no code and nonce 7.
- Every pay reverts at the mint of [the SBT](https://etherscan.io/address/0x7c53f45490b92ab57026bf8890e8dd4ee0f13cf0#code) because Counter is not an operator; the same owner can enable it with setOperator.

## Reviewer notes

### Mechanism

pay (Counter.sol lines 2279-2300) hashes the order fields with abi.encodePacked and requires ECDSA.recover(dataHash, v, r, s) == signer (line 2281), then forwards the payment to finance and mints an SBT. ECDSA.recover (lines 655-659) calls tryRecover, which calls ecrecover (line 643); a zero result becomes RecoverError.InvalidSignature (lines 644-646) and recover reverts ECDSAInvalidSignature (line 668). Under EIP-8151 ecrecover returns nothing for an account with real code (an EIP-7702 delegation still recovers), so once the signer account takes real code every pay call reverts. setSigner (lines 2267-2271) is onlyOwner (Ownable _checkOwner, lines 466-469) and writes signer (line 2270); it needs no signature from the signer. At the block signer() is 0xbe4ddeca0a0193b8495840b541f77bf280ce2c48 (no code, nonce 0) and owner() is 0xcbdcfd2b5249c3e30af4bf4da73fb03ab213ae79 (no code, nonce 7); a call to setSigner from the owner succeeds and from a non-owner reverts OwnableUnauthorizedAccount (0x118cdaa7). pay also calls SBT(sbt).mint (line 2299); at the block sbt() is 0x7c53f45490b92ab57026bf8890e8dd4ee0f13cf0, operators(Counter) is false and mint reverts 'no permission', so every pay reverts and the signed path is dormant. The SBT's owner is the same owner, and a call from it to setOperator(Counter, true) succeeds, reopening the path.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for a signer with code: pay has one ECDSA recovery compared with the stored signer (Counter.sol line 2281), and selector 0x1626ba7e is absent from the runtime code.
- Ruled out: A fixed gas amount: the ECDSA library calls ecrecover with no gas argument (Counter.sol line 643), so it forwards the available gas and the higher recovery price does not break it by itself.
- Ruled out: A signature re-checked after another party relied on it: the signer's signature is checked only in the pay call that uses it, and nothing stores a signature for a later check.
- Ruled out: A direct path that pays without a signature: every pay call requires the recovered address to equal signer (line 2281).
- Ruled out: An unused implementation: the contract is not a proxy, and its own storage holds a signer, an owner and the finance and sbt addresses at the block.
- Ruled out: A closed path: the ETH branch is disabled at the block (acceptTokens[address(0)] is false), but the owner can enable tokens with setAcceptToken; the signed path is dormant because Counter is not an SBT operator, and the same owner can reopen it with SBT.setOperator, so it is not closed for good.
- Ruled out: The row's family count says one more address runs this code; the dossier lists no copy address, and this card is about this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
