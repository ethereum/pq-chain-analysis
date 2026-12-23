---
id: claimsignature-1bc1f344-fixed-signer
format: 2
title: Token claims cannot resume if the contract's fixed signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Every claim needs a signature of a key set only at deployment; claimants cannot make that key vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1bc1f3442080db1f5c36898a878359f3e28f3bd8'
  name: ClaimSignature
  code: verified
  code_url: https://etherscan.io/address/0x1bc1f3442080db1f5c36898a878359f3e28f3bd8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x51f04ec64f54f9cbb5c19ad0a1c38da7f52ea6d1'
value:
  usd: 16
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Move the tokens to a new claim contract with another signer before this signer takes real code, if claims
  are to reopen.
evidence_level: source
checks:
- id: claim-check
  source: '0x1bc1f3442080db1f5c36898a878359f3e28f3bd8'
  file: contracts/trump/ClaimSignature.sol
  lines:
  - 56
  - 57
  has: if (!validSignature(msg.sender, amount, signature))
  says: claim reverts unless validSignature accepts the signature for the caller and amount
  for:
  - evidence-1
  - justification
  - what
- id: caller
  source: '0x1bc1f3442080db1f5c36898a878359f3e28f3bd8'
  file: contracts/trump/ClaimSignature.sol
  line: 69
  has: token.safeTransfer(msg.sender, amount);
  says: claim pays the tokens to the caller, who submits the signature
  for:
  - justification
  - what
- id: match
  source: '0x1bc1f3442080db1f5c36898a878359f3e28f3bd8'
  file: contracts/trump/ClaimSignature.sol
  lines:
  - 89
  - 94
  has: return _signer == signer;
  says: the address recovered with ECDSA must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: set-once
  source: '0x1bc1f3442080db1f5c36898a878359f3e28f3bd8'
  file: contracts/trump/ClaimSignature.sol
  lines:
  - 41
  - 44
  has: signer = _signer;
  says: signer is assigned in the constructor, its only write in the source
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-setter
  selector: '0x1bc1f3442080db1f5c36898a878359f3e28f3bd8'
  fn: setSigner(address)
  absent: true
  says: the code has no setSigner(address) function
  for:
  - notes
- id: ecrecover
  source: '0x1bc1f3442080db1f5c36898a878359f3e28f3bd8'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with the ecrecover precompile
  for:
  - what
- id: empty-reverts
  source: '0x1bc1f3442080db1f5c36898a878359f3e28f3bd8'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 143
  - 167
  has: revert ECDSAInvalidSignature();
  says: an empty recovery reverts
  for:
  - what
- id: no-1271
  bytecode: '0x1bc1f3442080db1f5c36898a878359f3e28f3bd8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: signer
  call: '0x1bc1f3442080db1f5c36898a878359f3e28f3bd8'
  fn: signer()(address)
  args: []
  is: '0x818153f875736430e1de6e986a13f813fba1efe8'
  says: the trusted key at the block
  for:
  - what
- id: signer-empty
  code: '0x818153f875736430e1de6e986a13f813fba1efe8'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - what
- id: paused
  call: '0x1bc1f3442080db1f5c36898a878359f3e28f3bd8'
  fn: paused()(bool)
  args: []
  is: 'true'
  says: the contract is paused at the block
  for:
  - evidence-2
  - what
- id: claim-paused
  source: '0x1bc1f3442080db1f5c36898a878359f3e28f3bd8'
  file: contracts/trump/ClaimSignature.sol
  lines:
  - 49
  - 53
  has: whenNotPaused
  says: claim runs only while the contract is not paused, and after the start time
  for:
  - what
- id: unpause
  source: '0x1bc1f3442080db1f5c36898a878359f3e28f3bd8'
  file: contracts/trump/ClaimSignature.sol
  lines:
  - 121
  - 123
  has: function unpause() external onlyOwner
  says: the owner can lift the pause
  for:
  - what
- id: unpause-owner
  call: '0x1bc1f3442080db1f5c36898a878359f3e28f3bd8'
  data: '0x3f4ba83a'
  from: '0x51f04ec64f54f9cbb5c19ad0a1c38da7f52ea6d1'
  is: 0x
  says: unpause called from the owner succeeds at the block
  for:
  - what
- id: owner
  call: '0x1bc1f3442080db1f5c36898a878359f3e28f3bd8'
  fn: owner()(address)
  args: []
  is: '0x51f04ec64f54f9cbb5c19ad0a1c38da7f52ea6d1'
  says: the owner at the block is a nonzero account
  for:
  - action
  - what
  - whose
- id: owner-empty
  code: '0x51f04ec64f54f9cbb5c19ad0a1c38da7f52ea6d1'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: owner-used
  nonce: '0x51f04ec64f54f9cbb5c19ad0a1c38da7f52ea6d1'
  is: 13
  says: the owner has sent transactions
  for:
  - notes
- id: start
  call: '0x1bc1f3442080db1f5c36898a878359f3e28f3bd8'
  fn: startTime()(uint256)
  args: []
  is: '1721905500'
  says: the start time is set and lies before the block
  for:
  - notes
- id: claims
  call: '0x1bc1f3442080db1f5c36898a878359f3e28f3bd8'
  fn: totalWalletsClaimed()(uint256)
  args: []
  is: '77'
  says: 77 wallets have claimed
  for:
  - evidence-2
- id: token
  call: '0x1bc1f3442080db1f5c36898a878359f3e28f3bd8'
  fn: token()(address)
  args: []
  is: '0x03dcee0d21ab39614c768dab67bfc33b0fc0a047'
  says: the token claims pay out
  for:
  - evidence-2
- id: symbol
  call: '0x03dcee0d21ab39614c768dab67bfc33b0fc0a047'
  fn: symbol()(string)
  args: []
  is: TRUMPCOIN
  says: the token's symbol
  for:
  - evidence-2
- id: tokens
  call: '0x03dcee0d21ab39614c768dab67bfc33b0fc0a047'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1bc1f3442080db1f5c36898a878359f3e28f3bd8'
  is: '599876800000000000000000000'
  says: the contract holds 599,876,800 tokens at the block (18 decimals)
  for:
  - evidence-2
- id: decimals
  call: '0x03dcee0d21ab39614c768dab67bfc33b0fc0a047'
  fn: decimals()(uint8)
  args: []
  is: '18'
  says: the token has 18 decimals
  for:
  - notes
- id: transfer
  call: '0x03dcee0d21ab39614c768dab67bfc33b0fc0a047'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x51f04ec64f54f9cbb5c19ad0a1c38da7f52ea6d1'
  - '1000000000000000000'
  from: '0x1bc1f3442080db1f5c36898a878359f3e28f3bd8'
  is: 'true'
  says: a token transfer from this contract succeeds at the block
  for:
  - notes
- id: fee
  source: '0x1bc1f3442080db1f5c36898a878359f3e28f3bd8'
  file: contracts/trump/ClaimSignature.sol
  lines:
  - 60
  - 62
  has: if (valueSent < _fee) revert InsufficientFee();
  says: each claimant pays a fee in ETH
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1bc1f3442080db1f5c36898a878359f3e28f3bd8'
  is: '8778000000000000'
  says: the contract holds 0.008778 ETH, what the default fee step adds up to over 77 claims
  for:
  - whose
- id: withdraw-eth
  source: '0x1bc1f3442080db1f5c36898a878359f3e28f3bd8'
  file: contracts/trump/ClaimSignature.sol
  lines:
  - 149
  - 152
  has: function withdrawNative(address to, uint256 amount) external onlyOwner
  says: the owner can withdraw the ETH
  for:
  - whose
- id: withdraw-token
  source: '0x1bc1f3442080db1f5c36898a878359f3e28f3bd8'
  file: contracts/trump/ClaimSignature.sol
  lines:
  - 140
  - 147
  has: IERC20(_token).safeTransfer(to, amount);
  says: withdrawToken, an owner function, sends any token to any address
  for:
  - action
  - what
  - whose
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1bc1f344, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-190, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: ClaimSignature: token claims need a voucher signed by a key set at deployment, and claimants
    submit it. PQ-17 INFORMATIONAL, liveness, unfixed third-party (owner''s 2026-12-19 ruling). Dormant: the contract
    is paused and its owner can unpause it. Refuter agreed.'
- who: "reader-190"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: ClaimSignature: token claims need a voucher signed by a key set at deployment, and claimants submit it. PQ-17 INFORMATIONAL, liveness, unfixed th"
  claims: "e4f48b6cb6a40281450e8612c9d4ea07a9069d10708b179b0311466860325c2e"
related: []
---

## What happens

The contract pays tokens to callers who show a signature of one fixed key. Claims are paused; the owner can reopen them. If the key's account takes real code, claims fail, and claimants cannot make it vouch; an EIP-7702 delegation keeps working. The owner can still withdraw the tokens.

## Evidence

- [claim](https://etherscan.io/address/0x1bc1f3442080db1f5c36898a878359f3e28f3bd8#code) reverts unless the signature recovers to signer, which only the constructor sets.
- [The contract](https://etherscan.io/address/0x1bc1f3442080db1f5c36898a878359f3e28f3bd8#readContract) is paused after 77 claims and still holds about 599.9 million TRUMPCOIN.

## Reviewer notes

### Mechanism

claim(amount, signature) (ClaimSignature.sol, lines 49-81) needs the contract unpaused and started, and a caller that has not claimed. validSignature (lines 83-95) recovers the signer of the eth-signed hash of (caller, amount) with OpenZeppelin ECDSA and compares it with signer. A match pays the amount of token to the caller, who also pays a fee in ETH. signer is written only in the constructor (line 43); the owner functions set the pause, start time and fees and withdraw tokens and ETH. The contract is not a proxy. Under EIP-8151 a signer account with real code makes ecrecover return nothing and ECDSA.recover reverts with ECDSAInvalidSignature. Under the amended text the signer's own code would have to vouch in the claimant's transaction, which the claimant cannot arrange. The signed path is dormant at the block: startTime has passed and tokens remain, but the contract is paused; the owner, an account with no code that has sent transactions, can unpause it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: validSignature has one branch (lines 83-95) and the bytecode lacks the isValidSignature selector.
- Ruled out: a setter for signer: line 43 in the constructor is its only write, and the code has no setSigner(address) selector.
- Ruled out: a path closed for good: unpause called from the owner succeeds, and a token transfer from this contract succeeds.
- Ruled out: an unset key: signer is a nonzero address without code.
- Ruled out: a claim without a signature: no other function pays a claimant; the owner could only send tokens itself with withdrawToken.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards the remaining gas.
- Ruled out: a signature relied on earlier and checked later: no source or read shows a claimant giving something up against the signature before the claim.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
