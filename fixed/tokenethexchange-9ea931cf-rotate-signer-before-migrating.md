---
id: tokenethexchange-9ea931cf-rotate-signer-before-migrating
format: 2
title: Token-to-ETH exchange claims stop if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the owner can replace that key or turn
  signatures off first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9ea931cf6ea8e9892790ad7a82211969bbb8877a'
  name: TokenEthExchange
  code: verified
  code_url: https://etherscan.io/address/0x9ea931cf6ea8e9892790ad7a82211969bbb8877a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x31687515325098569191eb89a0edd0fee0ca6b91'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before that key's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x9ea931cf6ea8e9892790ad7a82211969bbb8877a'
  file: TokenEthExchange.sol
  line: 3133
  has: contract TokenEthExchange is Ownable, ReentrancyGuard {
  says: the contract is TokenEthExchange
  for:
  - what
- id: reqon
  call: '0x9ea931cf6ea8e9892790ad7a82211969bbb8877a'
  fn: requireSignature()(bool)
  is: true
  says: signatures are required for claims at the block
  for:
  - what
- id: sigonly
  source: '0x9ea931cf6ea8e9892790ad7a82211969bbb8877a'
  file: TokenEthExchange.sol
  line: 3229
  has: require(!requireSignature, "Signature required for claiming");
  says: the unsigned claim reverts while signatures are required
  for:
  - what
- id: verify
  source: '0x9ea931cf6ea8e9892790ad7a82211969bbb8877a'
  file: TokenEthExchange.sol
  line: 3247
  has: require(_verifySignature(messageHash, signature), "Invalid signature");
  says: the signed claim requires the signature to verify
  for:
  - evidence-1
  - what
- id: recover
  source: '0x9ea931cf6ea8e9892790ad7a82211969bbb8877a'
  file: TokenEthExchange.sol
  line: 3280
  has: address recovered = ethSignedMessageHash.recover(signature);
  says: the pass is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x9ea931cf6ea8e9892790ad7a82211969bbb8877a'
  file: TokenEthExchange.sol
  line: 3281
  has: return recovered == signer;
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x9ea931cf6ea8e9892790ad7a82211969bbb8877a'
  file: TokenEthExchange.sol
  line: 3268
  has: '(bool success, ) = payable(msg.sender).call{value: ethAmount}("");'
  says: a claim pays the caller's pending ETH
  for:
  - what
- id: ecrecover
  source: '0x9ea931cf6ea8e9892790ad7a82211969bbb8877a'
  file: TokenEthExchange.sol
  line: 365
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover precompile
  for:
  - what
- id: zero
  source: '0x9ea931cf6ea8e9892790ad7a82211969bbb8877a'
  file: TokenEthExchange.sol
  lines:
  - 366
  - 367
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery is an invalid signature
  for:
  - what
- id: revert
  source: '0x9ea931cf6ea8e9892790ad7a82211969bbb8877a'
  file: TokenEthExchange.sol
  line: 390
  has: revert ECDSAInvalidSignature();
  says: an invalid signature reverts
  for:
  - what
- id: signer
  call: '0x9ea931cf6ea8e9892790ad7a82211969bbb8877a'
  fn: signer()(address)
  is: '0x27792d2510c38a9a4de5429155c8e09934883675'
  says: the stored signer key at the block
  for:
  - what
- id: signercode
  code: '0x27792d2510c38a9a4de5429155c8e09934883675'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: signernonce
  nonce: '0x27792d2510c38a9a4de5429155c8e09934883675'
  is: 0
  says: the signer account has sent no transaction
  for:
  - notes
- id: setsigner
  source: '0x9ea931cf6ea8e9892790ad7a82211969bbb8877a'
  file: TokenEthExchange.sol
  lines:
  - 3414
  - 3416
  has: signer = newSigner;
  says: setSigner, onlyOwner, replaces the signer
  for:
  - action
  - evidence-1
  - justification
- id: setreq
  source: '0x9ea931cf6ea8e9892790ad7a82211969bbb8877a'
  file: TokenEthExchange.sol
  lines:
  - 3406
  - 3407
  has: requireSignature = required;
  says: setRequireSignature, onlyOwner, turns the signature requirement on or off
  for:
  - justification
- id: owner
  call: '0x9ea931cf6ea8e9892790ad7a82211969bbb8877a'
  fn: owner()(address)
  is: '0x31687515325098569191eb89a0edd0fee0ca6b91'
  says: the owner at the block
  for:
  - action
  - evidence-1
  - justification
- id: ownercode
  code: '0x31687515325098569191eb89a0edd0fee0ca6b91'
  is: empty
  says: the owner has no code at the block
  for:
  - action
  - justification
- id: ownernonce
  nonce: '0x31687515325098569191eb89a0edd0fee0ca6b91'
  is: 88
  says: the owner is an account that has sent 88 transactions
  for:
  - action
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9ea931cf6ea8e9892790ad7a82211969bbb8877a'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: token
  call: '0x9ea931cf6ea8e9892790ad7a82211969bbb8877a'
  fn: token()(address)
  is: '0x6cfa51717307aa6b6f9de21440a900b1f50acd8e'
  says: the token the exchange takes
  for:
  - what
- id: tokbal
  call: '0x6cfa51717307aa6b6f9de21440a900b1f50acd8e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9ea931cf6ea8e9892790ad7a82211969bbb8877a'
  is: '0'
  says: the contract holds none of its token
  for:
  - what
- id: toksym
  call: '0x6cfa51717307aa6b6f9de21440a900b1f50acd8e'
  fn: symbol()(string)
  is: ETHSTR
  says: the token's symbol is ETHSTR
  for:
  - what
- id: minimum
  call: '0x9ea931cf6ea8e9892790ad7a82211969bbb8877a'
  fn: minimumEthAmount()(uint256)
  is: '3000000000000000000'
  says: an exchange must pay at least 3 ETH at the block
  for:
  - what
- id: minreq
  source: '0x9ea931cf6ea8e9892790ad7a82211969bbb8877a'
  file: TokenEthExchange.sol
  line: 3209
  has: require(ethAmount >= minimumEthAmount, "ETH amount below minimum");
  says: startExchange requires the ETH owed to reach minimumEthAmount
  for:
  - what
- id: balreq
  source: '0x9ea931cf6ea8e9892790ad7a82211969bbb8877a'
  file: TokenEthExchange.sol
  line: 3210
  has: require(address(this).balance >= ethAmount, "Insufficient contract ETH balance");
  says: startExchange requires the contract to hold the ETH owed
  for:
  - what
- id: receive
  source: '0x9ea931cf6ea8e9892790ad7a82211969bbb8877a'
  file: TokenEthExchange.sol
  lines:
  - 3429
  - 3431
  has: receive() external payable {
  says: receive() accepts ETH from anyone, with no owner check
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-9ea931cf, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TokenEthExchange 0x9ea931cf: claimEthWithSignature recovers an ERC-191 hash with OZ ECDSA.recover
    and requires it to equal the stored signer 0x2779...3675 (no code, nonce 0); a zero recovery reverts, so if
    the signer''s account takes real code, signed claims stop. requireSignature is true at block 26438999, so the
    unsigned claimEth is closed. The owner 0x3168...6b91 (no code, nonce 88) can change the signer with setSigner
    and switch the requirement with setRequireSignature. The contract is dormant: it holds 0 ETH and 0 ETHSTR at
    the block. startExchange needs at least 3 ETH in the contract (minimumEthAmount 3 ETH, line 3209; balance check,
    line 3210), and anyone can send ETH through receive() (3429-3431). Rated INFORMATIONAL, PQ-17 rotate-signer-before-migrating,
    liveness, confirmed. I removed the claim that the owner, who holds about 994M ETHSTR, can fund it. A refuter
    objected; the author corrected the card, and the refuter then agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Pinned checks and verified source establish the dormant signer-gated claim path, zero ETH and ETHSTR balances, 3 ETH funding minimum, and owner-controlled signer rotation; no duplicate exists."
  claims: "3025d76b607229ce131e125147744eb15bdbda10973c3460ff23cc5edf5b27be"
related: []
---

## What happens

This token-to-ETH exchange pays claims only with a pass from its signer key, required at the block. It is dormant, holding no ETH and no ETHSTR; an exchange needs 3 ETH in it, which anyone can send. If the signer's account takes real code, every pass fails; an EIP-7702 delegation keeps working.

## Evidence

- [claimEthWithSignature](https://etherscan.io/address/0x9ea931cf6ea8e9892790ad7a82211969bbb8877a#code) pays only if ECDSA recovers the stored signer; the owner can change it with setSigner.

## Reviewer notes

### Mechanism

claimEthWithSignature (TokenEthExchange.sol 3236-3253) requires requireSignature (true at the block), hashes (caller, nonce, this contract) and calls _verifySignature (3278-3282), which recovers the ERC-191 hash with OpenZeppelin ECDSA.recover and requires the result to equal the stored signer, 0x2779...3675 at the block, an account with no code and nonce 0. ecrecover returning zero is an invalid signature and reverts (365-367, 390). Under EIP-8151 a signer with real code recovers to zero, so every signed claim reverts. A passing claim runs _processClaim (3257-3272), which pays the caller's pending exchange in ETH. claimEth (3228-3231) pays the same claim without a signature, but only while requireSignature is false. setSigner (3414-3418) and setRequireSignature (3406-3409) are onlyOwner; the owner 0x3168...6b91 has no code and has sent 88 transactions. At the block the contract holds 0 ETH and 0 of its token 0x6cfa...cd8e (ETHSTR), so it is dormant: startExchange (3203-3224) requires the ETH owed to be at least minimumEthAmount, 3 ETH at the block (3209), and the contract to hold that ETH (3210), so an exchange needs at least 3 ETH in the contract. Anyone can send ETH to it through receive() (3429-3431).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifySignature (3278-3282) has none, only ECDSA recovery.
- Ruled out: path closed for good: the contract holds no ETH and no ETHSTR at the block, but startExchange needs only at least 3 ETH in the contract (3209-3210), anyone can send ETH through receive() (3429-3431), and the owner, an account that has sent 88 transactions, can replace the signer, so the path is dormant, not closed.
- Ruled out: a direct path on the same terms: claimEth pays without a pass only after the owner sets requireSignature to false; while it is true the pass is the only gate.
- Ruled out: breaks by itself: the recovery goes through Solidity's ecrecover, which forwards all gas; no fixed gas amount.
- Ruled out: unused implementation: the address is not a proxy and was deployed with its own token, rate, signer and owner set in the constructor.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
