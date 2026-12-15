---
id: blurexchange-00000000-signed-shortcut-lost
format: 2
title: Blur traders whose accounts take real code lose signed orders
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a trader moves to real code; direct trades and cancels stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x000000000000ad05ccc4f10045630fb830b95127'
  name: BlurExchange
  project: blur
  label: 'Blur.io: Marketplace'
  code: verified
  code_url: https://etherscan.io/address/0x983e96c26782a8db500a6fb8ab47a52e1b44862d#code
  proxy_of: '0x983e96c26782a8db500a6fb8ab47a52e1b44862d'
  copies: 4
  family: b7be6d23d819d0a87ad5a93bd18223c6
  upgradeable: 'yes'
  admin: '0xfa9fb502534761dbddacf5b7e2aa84684815f1bb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Tell traders that signed orders stop for accounts with real code; they can still trade, cancel and bump
  nonces by direct call.
evidence_level: source
checks:
- id: name
  source: '0x983e96c26782a8db500a6fb8ab47a52e1b44862d'
  file: contracts/BlurExchange.sol
  line: 71
  has: string public constant NAME = "Blur Exchange";
  says: the code names itself Blur Exchange
  for:
  - project
  - what
- id: ecdsa
  source: '0x983e96c26782a8db500a6fb8ab47a52e1b44862d'
  file: contracts/BlurExchange.sol
  line: 535
  has: address recoveredSigner = ecrecover(digest, v, r, s);
  says: _verify recovers the signer with the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x983e96c26782a8db500a6fb8ab47a52e1b44862d'
  file: contracts/BlurExchange.sol
  line: 539
  has: return signer == recoveredSigner;
  says: the recovered address must equal the expected signer
  for:
  - evidence-1
  - justification
  - what
- id: user-auth
  source: '0x983e96c26782a8db500a6fb8ab47a52e1b44862d'
  file: contracts/BlurExchange.sol
  line: 472
  has: return _verify(trader, hashToSign, v, r, s);
  says: for a user order the expected signer is the order's trader
  for:
  - evidence-1
  - what
- id: self
  source: '0x983e96c26782a8db500a6fb8ab47a52e1b44862d'
  file: contracts/BlurExchange.sol
  lines:
  - 419
  - 420
  has: if (order.order.trader == msg.sender) {
  says: an order whose trader sends the call needs no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cancel
  source: '0x983e96c26782a8db500a6fb8ab47a52e1b44862d'
  file: contracts/BlurExchange.sol
  line: 277
  has: require(msg.sender == order.trader, "Not sent by trader");
  says: cancelOrder is a direct call by the order's trader
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nonce
  source: '0x983e96c26782a8db500a6fb8ab47a52e1b44862d'
  file: contracts/BlurExchange.sol
  line: 302
  has: nonces[msg.sender] += 1;
  says: incrementNonce voids all of the caller's orders by direct call
  for:
  - action
  - justification
- id: open-guard
  source: '0x983e96c26782a8db500a6fb8ab47a52e1b44862d'
  file: contracts/BlurExchange.sol
  line: 36
  has: require(isOpen == 1, "Closed");
  says: execute and bulkExecute run only while isOpen is 1
  for:
  - what
- id: open-close
  source: '0x983e96c26782a8db500a6fb8ab47a52e1b44862d'
  file: contracts/BlurExchange.sol
  lines:
  - 57
  - 64
  has: function close() external onlyOwner {
  says: the owner opens and closes the exchange
  for:
  - notes
- id: no-1271
  bytecode: '0x983e96c26782a8db500a6fb8ab47a52e1b44862d'
  has: 1626ba7e
  absent: true
  says: the implementation code holds no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: is-open
  call: '0x000000000000ad05ccc4f10045630fb830b95127'
  fn: isOpen()(uint256)
  args: []
  is: '1'
  says: the exchange is open at the block
  for:
  - what
- id: owner
  call: '0x000000000000ad05ccc4f10045630fb830b95127'
  fn: owner()(address)
  args: []
  is: '0xfa9fb502534761dbddacf5b7e2aa84684815f1bb'
  says: the owner who can close, reopen and upgrade the exchange
  for:
  - notes
- id: owner-code
  code: '0xfa9fb502534761dbddacf5b7e2aa84684815f1bb'
  is: contract
  says: the owner is a contract account, a live key holder
  for:
  - notes
- id: delegate
  call: '0x000000000000ad05ccc4f10045630fb830b95127'
  fn: executionDelegate()(address)
  args: []
  is: '0x00000000000111abe46ff893f3b2fdf1f759a8a8'
  says: the execution delegate that moves the traded tokens
  for:
  - what
- id: delegate-approved
  call: '0x00000000000111abe46ff893f3b2fdf1f759a8a8'
  fn: contracts(address)(bool)
  args:
  - '0x000000000000ad05ccc4f10045630fb830b95127'
  is: 'true'
  says: the execution delegate lets this exchange move tokens
  for:
  - what
- id: oracle-flag
  source: '0x983e96c26782a8db500a6fb8ab47a52e1b44862d'
  file: contracts/BlurExchange.sol
  line: 404
  has: if (order.order.extraParams.length > 0 && order.order.extraParams[0] == 0x01) {
  says: orders with the oracle flag also need the oracle's signature
  for:
  - what
- id: oracle-verify
  source: '0x983e96c26782a8db500a6fb8ab47a52e1b44862d'
  file: contracts/BlurExchange.sol
  line: 516
  has: return _verify(oracle, oracleHash, v, r, s);
  says: the oracle signature must recover the stored oracle address
  for:
  - what
- id: oracle
  call: '0x000000000000ad05ccc4f10045630fb830b95127'
  fn: oracle()(address)
  args: []
  is: '0x000000000000000000000000000000000000dead'
  says: the stored oracle is the dead address at the block
  for:
  - what
- id: policy-guard
  source: '0x983e96c26782a8db500a6fb8ab47a52e1b44862d'
  file: contracts/BlurExchange.sol
  line: 556
  has: require(policyManager.isPolicyWhitelisted(sell.matchingPolicy), "Policy is not whitelisted");
  says: every fill needs a whitelisted matching policy (also line 560)
  for:
  - what
- id: policy-manager
  call: '0x000000000000ad05ccc4f10045630fb830b95127'
  fn: policyManager()(address)
  args: []
  is: '0x3a35a3102b5c6bd1e4d3237248be071ef53c8331'
  says: the policy manager this exchange asks
  for:
  - what
- id: policy-count
  call: '0x3a35a3102b5c6bd1e4d3237248be071ef53c8331'
  fn: viewCountWhitelistedPolicies()(uint256)
  args: []
  is: '2'
  says: two matching policies are whitelisted at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-103, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Blur traders whose accounts take real code
    lose signed orders. The refuter was unsure (oracle and policy whitelist unread); after its answer (kept as refute-before-edit.json)
    the card read oracle() (the dead address: only orders without the oracle flag fill), policyManager() and the
    whitelist count (2), and the card check accepted.'
- who: "reader-103"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verify (BlurExchange.sol:535-539) needs ecrecover to equal the trader, with no ERC-1271; trader==msg.sender (419), cancelOrder (277) and incrementNonce (302) stay direct; open at block"
  claims: "39fb623423be4a0ce9d0521e90506515ddf2e134375ac9db766352ef09ef942d"
related: []
---

## What happens

Blur's exchange fills an order its trader signed with ECDSA or sent itself. It is open with two whitelisted policies; its oracle is the dead address, so orders flagged for the oracle fail. Traders whose accounts take real code lose signed orders; EIP-7702 delegations, direct trades and cancels work.

## Evidence

- [_verify](https://etherscan.io/address/0x983e96c26782a8db500a6fb8ab47a52e1b44862d#code) accepts an order only if ecrecover returns its trader; it never asks a trader with code through ERC-1271.
- [_validateSignatures](https://etherscan.io/address/0x983e96c26782a8db500a6fb8ab47a52e1b44862d#code) skips the signature when the trader sends the trade; cancelOrder is a direct call.

## Reviewer notes

### Mechanism

execute and bulkExecute (whenOpen, isOpen == 1) run _execute, which checks both orders' parameters, then _validateSignatures for each side. If extraParams[0] is 0x01 the stored oracle must also sign within blockRange blocks; at the block the oracle is 0x...dEaD, so such orders cannot fill until the owner calls setOracle. If order.trader == msg.sender the order needs no signature; otherwise _validateUserAuthorization recovers a single or Merkle-root (bulk) signature and _verify requires ecrecover to equal the trader. The matching policy must be whitelisted by the policy manager (0x3a35...8331, two policies whitelisted), and tokens and WETH move through the execution delegate, which must list this exchange. ETH payment requires the buyer to send the call. cancelOrder (msg.sender == trader) and incrementNonce act by direct call. A seller with real code can still sell into a signed bid by sending execute; a buyer can still buy a signed listing. The owner can open or close the exchange and upgrade it (UUPS, _authorizeUpgrade onlyOwner).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: ERC-1271 for traders with code: _verify uses ecrecover only, and the implementation has no 0x1626ba7e (no SignatureChecker library is imported).
- Ruled out: A rated issue: no fixed gas to the precompile (ecrecover is a plain Solidity call) and the signature is checked in the same call that fills the order.
- Ruled out: Oracle-authorised orders trust a stored oracle key the owner can replace with setOracle (lines 327-334); the oracle is the dead address at the block, so those orders are closed until the owner sets one. A separate key-rotation question, not folded here.
- Ruled out: Implementation used alone: its constructor disables initializers (line 122), so nobody can set it up at its own address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
