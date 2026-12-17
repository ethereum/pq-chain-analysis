---
id: advancedshadowdepositsuperfarmxenna-75e6751d-rotate-signer-before-migrating
format: 2
title: Rotate the deposit contract's signer before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A stored signer whose account takes real code stops verifying; the owner can set another signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x75e6751d477114d3fc1b61527cbc40fff167f98a'
  name: AdvancedShadowDepositSuperFarmXenna
  code: verified
  code_url: https://etherscan.io/address/0x75e6751d477114d3fc1b61527cbc40fff167f98a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd3d3ced11d3cdf956f865ab2ff74783fa1cc06ac'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set another trusted signer with setTrustedSigner before the current signer's account takes real code; an
  EIP-7702 delegation keeps working.
evidence_level: source
checks:
- id: deposit-recover
  source: '0x75e6751d477114d3fc1b61527cbc40fff167f98a'
  file: contracts/AdvancedShadowDepositSuperFarmXenna.sol
  line: 65
  has: address signedBy = _msgForSign.recover(_signature);
  says: deposit recovers the signer from the message with ECDSA
  for:
  - evidence-1
  - what
- id: deposit-signer
  source: '0x75e6751d477114d3fc1b61527cbc40fff167f98a'
  file: contracts/AdvancedShadowDepositSuperFarmXenna.sol
  lines:
  - 66
  - 69
  has: trustedSigner[_rewardToken][signedBy].isValid == true
  says: deposit accepts only a recovered address stored as a valid signer for the reward token
  for:
  - evidence-1
  - justification
  - what
- id: withdraw-recover
  source: '0x75e6751d477114d3fc1b61527cbc40fff167f98a'
  file: contracts/AdvancedShadowDepositSuperFarmXenna.sol
  line: 111
  has: address signedBy = _msgForSign.recover(_signature);
  says: withdraw recovers the signer from the message with ECDSA
  for:
  - evidence-1
  - what
- id: withdraw-signer
  source: '0x75e6751d477114d3fc1b61527cbc40fff167f98a'
  file: contracts/AdvancedShadowDepositSuperFarmXenna.sol
  lines:
  - 112
  - 115
  has: trustedSigner[_rewardToken][signedBy].isValid == true
  says: withdraw accepts only a recovered address stored as a valid signer for the reward token
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-call
  source: '0x75e6751d477114d3fc1b61527cbc40fff167f98a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers the signer with the ecrecover precompile
  for:
  - evidence-3
  - justification
  - what
- id: ecdsa-zero
  source: '0x75e6751d477114d3fc1b61527cbc40fff167f98a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 153
  - 155
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }
  says: an empty recovery is treated as an invalid signature
  for:
  - evidence-3
  - justification
  - what
- id: ecdsa-revert
  source: '0x75e6751d477114d3fc1b61527cbc40fff167f98a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: the invalid-signature error reverts the call
  for:
  - evidence-3
  - what
- id: setter
  source: '0x75e6751d477114d3fc1b61527cbc40fff167f98a'
  file: contracts/AdvancedShadowDepositSuperFarmXenna.sol
  lines:
  - 145
  - 150
  has: function setTrustedSigner( address _rewardToken, address _signer, address _paymentAddress, bool _isValid
    ) public onlyOwner
  says: setTrustedSigner is onlyOwner and takes the token, signer and payment address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-write
  source: '0x75e6751d477114d3fc1b61527cbc40fff167f98a'
  file: contracts/AdvancedShadowDepositSuperFarmXenna.sol
  lines:
  - 151
  - 152
  has: trustedSigner[_rewardToken][_signer].isValid = _isValid;
  says: setTrustedSigner stores the signer's validity and payment address for the token
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x75e6751d477114d3fc1b61527cbc40fff167f98a'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 51
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: only the owner passes the onlyOwner guard
  for:
  - action
  - evidence-2
- id: owner
  call: '0x75e6751d477114d3fc1b61527cbc40fff167f98a'
  fn: owner()(address)
  is: '0xd3d3ced11d3cdf956f865ab2ff74783fa1cc06ac'
  says: the owner at the block is 0xd3d3ced11d3cdf956f865ab2ff74783fa1cc06ac
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xd3d3ced11d3cdf956f865ab2ff74783fa1cc06ac'
  is: empty
  says: the owner account holds no code at the block
  for:
  - action
  - evidence-2
  - what
- id: owner-nonce
  nonce: '0xd3d3ced11d3cdf956f865ab2ff74783fa1cc06ac'
  is: 308
  says: 'the owner account has sent transactions: nonce 308 at the block'
  for:
  - action
  - evidence-2
  - what
- id: guard
  call: '0x75e6751d477114d3fc1b61527cbc40fff167f98a'
  fn: setTrustedSigner(address,address,address,bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - '0x0000000000000000000000000000000000000003'
  - true
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: a setTrustedSigner call from a non-owner reverts
  for:
  - action
  - evidence-2
  - justification
- id: rotate-ok
  call: '0x75e6751d477114d3fc1b61527cbc40fff167f98a'
  fn: setTrustedSigner(address,address,address,bool)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - '0x0000000000000000000000000000000000000003'
  - true
  from: '0xd3d3ced11d3cdf956f865ab2ff74783fa1cc06ac'
  reverts: false
  says: a setTrustedSigner call from the owner succeeds at the block
  is: 0x
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x75e6751d477114d3fc1b61527cbc40fff167f98a'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector is absent from the runtime code
  for:
  - evidence-3
  - justification
- id: no-1271-legacy
  bytecode: '0x75e6751d477114d3fc1b61527cbc40fff167f98a'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is absent from the runtime code
  for:
  - evidence-3
  - justification
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x75e6751d477114d3fc1b61527cbc40fff167f98a'
  is: '0'
  says: the contract holds 0 wei at the block
  for:
  - what
- id: msg-hash
  source: '0x75e6751d477114d3fc1b61527cbc40fff167f98a'
  file: contracts/AdvancedShadowDepositSuperFarmXenna.sol
  lines:
  - 180
  - 188
  has: keccak256(abi.encode(_user, _pid, _amount, _type, _rewardToken))
  says: the signed message binds the user, pid, amount, type and reward token
  for:
  - notes
- id: token-deposit
  source: '0x75e6751d477114d3fc1b61527cbc40fff167f98a'
  file: contracts/AdvancedShadowDepositSuperFarmXenna.sol
  lines:
  - 36
  - 47
  has: function tokenDeposit(address _token, uint _amount, uint _pid) external
  says: tokenDeposit opens a position without a signature
  for:
  - notes
- id: token-dest
  source: '0x75e6751d477114d3fc1b61527cbc40fff167f98a'
  file: contracts/AdvancedShadowDepositSuperFarmXenna.sol
  lines:
  - 39
  - 43
  has: IERC20(_token).safeTransferFrom( msg.sender, tokenKeeper, _amount );
  says: tokenDeposit sends the user's tokens to tokenKeeper
  for:
  - notes
- id: tokenkeeper-zero
  storage: '0x75e6751d477114d3fc1b61527cbc40fff167f98a'
  slot: 4
  is: '0x0'
  says: the token keeper slot holds 0 at the block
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
- who: r-75e6751d, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the card never states the contract''s state at the block: it shows no use (0 transactions
    in 90 days, no recovery on record), holds 0 wei and its token keeper slot is zero, while a live owner can set
    a signer; a dormant contract a live owner could restart must state its dormancy.; evidence-2: setTrustedSigner
    writes the entry for the signer given (isValid and paymentAddress) and does not replace a stored signer; the
    card should say it sets or enables a trusted signer for the token. (the card was edited after this answer)'
- who: reader-145, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept INFORMATIONAL PQ-17: AdvancedShadowDepositSuperFarmXenna 0x75e6751d477114d3fc1b61527cbc40fff167f98a
    recovers the signature with ECDSA in deposit and withdraw and requires trustedSigner[rewardToken][signer].isValid
    (lines 65-69, 111-115); setTrustedSigner is onlyOwner and sets or enables a trusted signer for the reward token
    (lines 145-153), and the owner 0xd3d3ced11d3cdf956f865ab2ff74783fa1cc06ac (no code, nonce 308) can call it.
    At the block the contract holds no ETH, its token keeper slot holds 0, and it had 0 calls in 90 days; the path
    is dormant and the live owner can set a signer. Resolved the refuter''s objections: What happens now states
    the state at the block (no ETH, token keeper slot 0, 0 calls in 90 days, live owner), and the evidence says
    setTrustedSigner sets or enables a trusted signer for the reward token rather than replacing a stored one.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deposit/withdraw recover with ECDSA and require trustedSigner[rewardToken][signer].isValid (65-69, 111-115); setTrustedSigner is onlyOwner and an owner call succeeds at the block."
  claims: "3222172ec7fd7de991b2816160074b990c47996067d0fb08ae9fee7a091da30f"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deposit/withdraw recover with ECDSA and require trustedSigner[rewardToken][signer].isValid (65-69, 111-115); setTrustedSigner is onlyOwner and an owner call succeeds at the block."
  claims: "3222172ec7fd7de991b2816160074b990c47996067d0fb08ae9fee7a091da30f"
related: []
---

## What happens

Deposit and withdraw accept only an ECDSA signer the owner sets per reward token; if its account takes real code, both revert until the owner sets another (EIP-7702 delegations work). At the block it holds no ETH, its token keeper slot holds 0 and it had 0 calls in 90 days; the owner is live.

## Evidence

- [Verified source](https://etherscan.io/address/0x75e6751d477114d3fc1b61527cbc40fff167f98a#code): deposit and withdraw recover with ECDSA and require a stored valid signer for the reward token.
- [setTrustedSigner](https://etherscan.io/address/0x75e6751d477114d3fc1b61527cbc40fff167f98a#code) is onlyOwner and sets or enables a trusted signer for the reward token; the owner is a live account whose call succeeds.
- [ECDSA](https://etherscan.io/address/0x75e6751d477114d3fc1b61527cbc40fff167f98a#code) recovers with ecrecover and reverts when it returns nothing; no ERC-1271 path is present.

## Reviewer notes

### Mechanism

AdvancedShadowDepositSuperFarmXenna is a standalone Ownable contract (no proxy; owner slot 0 is 0xd3d3ced11d3cdf956f865ab2ff74783fa1cc06ac, an account with no code and nonce 308). deposit (lines 54-92) and withdraw (100-138) each hash the user, pid, amount, type and reward token (getMsgForSign, 180-188), recover the signature with ECDSA (65, 111) and require trustedSigner[_rewardToken][signedBy].isValid == true (66-69, 112-115). ECDSA.recover calls ecrecover (ECDSA.sol line 152) and reverts with 'ECDSA: invalid signature' when it returns address(0) (153-155, 27). setTrustedSigner (145-153) is onlyOwner and writes isValid and paymentAddress for any (token, signer) pair; a call from the owner succeeds at the block and a non-owner call reverts 'Ownable: caller is not the owner'. Under EIP-8151 ecrecover returns nothing for an account with real code (an EIP-7702 delegation still recovers), so a stored signer whose account takes real code makes deposit and withdraw revert until the owner stores another signer. Both ERC-1271 selectors are absent from the runtime code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: both isValidSignature selectors (0x1626ba7e, 0x20c13b0b) are absent from the runtime code, and deposit and withdraw compare the recovered address directly (lines 66-69, 112-115).
- Ruled out: A fixed gas amount: ecrecover is called from Solidity with no gas operand (ECDSA.sol line 152), so the higher recovery cost does not break the call by itself.
- Ruled out: A signature rechecked after another party relied on it: recovery and the token transfer are in the same call (deposit 65-88, withdraw 111-136).
- Ruled out: A direct call doing the same act: tokenDeposit (lines 36-47) needs no signature but sends the user's tokens to tokenKeeper, not to the signer's payment address, and opens a position; it does not move tokens out of the payment address.
- Ruled out: A closed path: setTrustedSigner (145-153) is onlyOwner, the owner is a live account without code (nonce 308), and a setTrustedSigner call from the owner succeeds at the block.
- Ruled out: An implementation not used on its own: the address is not a proxy (no delegation or upgrade selector), the owner slot belongs to it, and the dossier lists no copies or dependents.
- Ruled out: State at the block: the dossier records 0 calls in the 90 days to the block; the ETH balance is 0 at the block.
- Ruled out: The stored signer's entries: trustedSigner is keyed by reward token and signer, so no call lists them; the card names no signer address.
- Ruled out: State at the block: the contract holds no ETH, its token keeper slot holds 0, and it had 0 calls in the 90 days to the block; the path is dormant but the live owner can set a signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
