---
id: buxswapclaimer-94836067-fixed-signer
format: 2
title: BuxSwap claims stop if the fixed claim signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; ECDSA recovery then fails for its claim vouchers.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x94836067243cadb3461ab2aa699ea208facfa68b'
  name: BuxSwapClaimer
  code: verified
  code_url: https://etherscan.io/address/0x94836067243cadb3461ab2aa699ea208facfa68b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x44da678f4836ee3fae02ff0df11804f66114af32'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the claim signer's account free of real code while claims remain, or have the vault owner set a new
  claimer.
evidence_level: source
checks:
- id: claim-hash
  source: '0x94836067243cadb3461ab2aa699ea208facfa68b'
  file: BuxSwapClaimer.sol
  lines:
  - 44
  - 46
  has: abi.encodePacked(_msgSender(), token, nonce, expires, amount)
  says: the voucher hash covers the caller, token, nonce, expiry and amount
  for:
  - evidence-1
  - what
- id: claim-req
  source: '0x94836067243cadb3461ab2aa699ea208facfa68b'
  file: BuxSwapClaimer.sol
  line: 47
  has: if (!isValidSignature(msgHash, signature)) revert InvalidSignature();
  says: a claim reverts unless the signature check passes
  for:
  - what
- id: claim-pays
  source: '0x94836067243cadb3461ab2aa699ea208facfa68b'
  file: BuxSwapClaimer.sol
  line: 50
  has: IBuxSwap(buxswapContract).claim(_msgSender(), token, amount);
  says: on a match, claim asks the vault to pay the caller
  for:
  - what
- id: prefix
  source: '0x94836067243cadb3461ab2aa699ea208facfa68b'
  file: BuxSwapClaimer.sol
  lines:
  - 58
  - 60
  has: abi.encodePacked("\x19Ethereum Signed Message:\n32", hash)
  says: the hash is wrapped with the eth_sign prefix before recovery
  for:
  - evidence-1
  - what
- id: compare
  source: '0x94836067243cadb3461ab2aa699ea208facfa68b'
  file: BuxSwapClaimer.sol
  line: 61
  has: return signedHash.recover(signature) == claimSigner;
  says: the recovered address must equal claimSigner
  for:
  - evidence-1
  - justification
  - what
- id: signer-var
  source: '0x94836067243cadb3461ab2aa699ea208facfa68b'
  file: BuxSwapClaimer.sol
  line: 15
  has: address public claimSigner; // ECDSA signer
  says: claimSigner is the trusted ECDSA signer
  for:
  - evidence-2
- id: ctor
  source: '0x94836067243cadb3461ab2aa699ea208facfa68b'
  file: BuxSwapClaimer.sol
  line: 20
  has: claimSigner = signer;
  says: the constructor sets claimSigner once
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bux-setter
  source: '0x94836067243cadb3461ab2aa699ea208facfa68b'
  file: BuxSwapClaimer.sol
  lines:
  - 24
  - 26
  has: function setBuxswapContract(address buxswap) external onlyOwner
  says: the owner's setter writes buxswapContract, not claimSigner
  for:
  - notes
- id: claim-fn
  source: '0x94836067243cadb3461ab2aa699ea208facfa68b'
  file: BuxSwapClaimer.sol
  line: 39
  has: ) external nonReentrant {
  says: claim is external with only the reentrancy guard, no owner or pause check
  for:
  - notes
- id: claim-checks
  source: '0x94836067243cadb3461ab2aa699ea208facfa68b'
  file: BuxSwapClaimer.sol
  lines:
  - 40
  - 41
  has: if (block.timestamp > expires) revert ClaimExpired();
  says: claim rejects a reused nonce and an expired voucher
  for:
  - notes
- id: msg-sender
  source: '0x94836067243cadb3461ab2aa699ea208facfa68b'
  file: Context.sol
  lines:
  - 17
  - 19
  has: return msg.sender;
  says: _msgSender returns msg.sender, so the caller is the account named in the voucher
  for:
  - what
- id: recover-revert
  source: '0x94836067243cadb3461ab2aa699ea208facfa68b'
  file: ECDSA.sol
  lines:
  - 102
  - 104
  has: _throwError(error);
  says: recover throws when tryRecover returns an error
  for:
  - what
- id: ecrecover
  source: '0x94836067243cadb3461ab2aa699ea208facfa68b'
  file: ECDSA.sol
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: zero-fails
  source: '0x94836067243cadb3461ab2aa699ea208facfa68b'
  file: ECDSA.sol
  lines:
  - 170
  - 172
  has: return (address(0), RecoverError.InvalidSignature);
  says: an empty recovery is an invalid signature, so recover reverts
  for:
  - justification
  - what
- id: throw-msg
  source: '0x94836067243cadb3461ab2aa699ea208facfa68b'
  file: ECDSA.sol
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: InvalidSignature reverts with this message
  for:
  - notes
- id: vault-name
  source: '0x4809aafefe5a4cba12eece83411c3a3495fba3f0'
  file: BuxSwap.sol
  line: 6
  has: contract BuxSwap is BuxSwapVault {
  says: the vault at 0x4809aafefe5a4cba12eece83411c3a3495fba3f0 is the verified BuxSwap contract
  for:
  - evidence-3
- id: vault-claim-src
  source: '0x4809aafefe5a4cba12eece83411c3a3495fba3f0'
  file: BuxSwapVault.sol
  line: 91
  has: if (_msgSender() != claimer) revert OnlyClaimer();
  says: only the claimer contract may call the vault's claim
  for:
  - what
- id: vault-pay-src
  source: '0x4809aafefe5a4cba12eece83411c3a3495fba3f0'
  file: BuxSwapVault.sol
  lines:
  - 96
  - 99
  has: _transfer(token, address(this), to, amount);
  says: the vault transfers the claimed token to the recipient
  for:
  - evidence-3
  - what
- id: vault-setclaimer-src
  source: '0x4809aafefe5a4cba12eece83411c3a3495fba3f0'
  file: BuxSwapVault.sol
  lines:
  - 103
  - 105
  has: function setClaimer(address _claimer) external onlyOwner
  says: the vault's owner can point the vault at a new claimer
  for:
  - action
  - evidence-3
- id: vault-withdraw-src
  source: '0x4809aafefe5a4cba12eece83411c3a3495fba3f0'
  file: BuxSwapVault.sol
  lines:
  - 112
  - 120
  has: ) external onlyOwner nonReentrant {
  says: withdrawToken is owner-only and sends a supported token to any address
  for:
  - evidence-3
- id: signer-getter
  call: '0x94836067243cadb3461ab2aa699ea208facfa68b'
  fn: claimSigner()(address)
  is: '0xfe7c12a8c394c724fb060ec8c15516b15ff28cc1'
  says: the stored claim signer at the block is 0xfe7c12a8c394c724fb060ec8c15516b15ff28cc1
  for:
  - what
- id: signer-code
  code: '0xfe7c12a8c394c724fb060ec8c15516b15ff28cc1'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - justification
  - what
- id: signer-nonce
  nonce: '0xfe7c12a8c394c724fb060ec8c15516b15ff28cc1'
  is: 0
  says: the signer account has sent no transaction; it signs off chain
  for:
  - notes
- id: vault-getter
  call: '0x94836067243cadb3461ab2aa699ea208facfa68b'
  fn: buxswapContract()(address)
  is: '0x4809aafefe5a4cba12eece83411c3a3495fba3f0'
  says: the claimer's vault at the block is 0x4809aafefe5a4cba12eece83411c3a3495fba3f0
  for:
  - notes
- id: vault-claimer
  call: '0x4809aafefe5a4cba12eece83411c3a3495fba3f0'
  fn: claimer()(address)
  is: '0x94836067243cadb3461ab2aa699ea208facfa68b'
  says: the vault's claimer is this contract
  for:
  - notes
- id: vault-paused
  call: '0x4809aafefe5a4cba12eece83411c3a3495fba3f0'
  fn: paused()(bool)
  is: false
  says: the vault is not paused at the block
  for:
  - evidence-3
- id: vault-owner
  call: '0x4809aafefe5a4cba12eece83411c3a3495fba3f0'
  fn: owner()(address)
  is: '0x44da678f4836ee3fae02ff0df11804f66114af32'
  says: the vault's owner is 0x44da678f4836ee3fae02ff0df11804f66114af32
  for:
  - action
- id: owner-getter
  call: '0x94836067243cadb3461ab2aa699ea208facfa68b'
  fn: owner()(address)
  is: '0x44da678f4836ee3fae02ff0df11804f66114af32'
  says: the claimer's owner is 0x44da678f4836ee3fae02ff0df11804f66114af32
  for:
  - notes
- id: owner-code
  code: '0x44da678f4836ee3fae02ff0df11804f66114af32'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
- id: owner-nonce
  nonce: '0x44da678f4836ee3fae02ff0df11804f66114af32'
  is: 37
  says: the owner account has sent 37 transactions, so its key is live
  for:
  - action
- id: vault-claim-revert
  call: '0x4809aafefe5a4cba12eece83411c3a3495fba3f0'
  fn: claim(address,address,uint256)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '0x0000000000000000000000000000000000000000'
  - 0
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x0a344953'
  says: the vault rejects claims not sent by the claimer contract
  for:
  - notes
- id: vault-setclaimer-revert
  call: '0x4809aafefe5a4cba12eece83411c3a3495fba3f0'
  fn: setClaimer(address)
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the vault's owner can replace the claimer
  for:
  - action
- id: bux-setter-revert
  call: '0x94836067243cadb3461ab2aa699ea208facfa68b'
  fn: setBuxswapContract(address)
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can change the vault address
  for:
  - notes
- id: claim-selector
  selector: '0x94836067243cadb3461ab2aa699ea208facfa68b'
  fn: claim(address,uint256,uint256,uint256,bytes)
  says: the deployed code has the claim function
  for:
  - notes
- id: no-set-claim-signer
  selector: '0x94836067243cadb3461ab2aa699ea208facfa68b'
  fn: setClaimSigner(address)
  absent: true
  says: the contract has no setClaimSigner function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-set-signer
  selector: '0x94836067243cadb3461ab2aa699ea208facfa68b'
  fn: setSigner(address)
  absent: true
  says: the contract has no setSigner function
  for:
  - evidence-2
  - justification
  - what
- id: no-upgrade
  selector: '0x94836067243cadb3461ab2aa699ea208facfa68b'
  fn: upgradeTo(address)
  absent: true
  says: the contract has no upgradeTo function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-upgrade2
  selector: '0x94836067243cadb3461ab2aa699ea208facfa68b'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the contract has no upgradeToAndCall function
  for:
  - notes
- id: no-1271
  selector: '0x94836067243cadb3461ab2aa699ea208facfa68b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no external ERC-1271 function in the runtime code
  for:
  - notes
- id: no-pause
  selector: '0x94836067243cadb3461ab2aa699ea208facfa68b'
  fn: pause()
  absent: true
  says: the claimer has no pause function
  for:
  - notes
- id: claim-junk
  call: '0x94836067243cadb3461ab2aa699ea208facfa68b'
  fn: claim(address,uint256,uint256,uint256,bytes)
  args:
  - '0x0000000000000000000000000000000000000000'
  - 0
  - 1
  - 9999999999
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'ECDSA: invalid signature'
  says: a claim with a zero-recovery signature reverts in the signature check
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x94836067243cadb3461ab2aa699ea208facfa68b'
  is: 0
  says: the claimer holds no ETH at the block
  for:
  - notes
- id: amend
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for an account with real code unless its own code vouched in that transaction
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-94836067, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-196, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BuxSwapClaimer is a PQ-17 migration notice (INFORMATIONAL, liveness): claim pays vault tokens on
    an ECDSA voucher from claimSigner set in the constructor, with no setter or upgrade. Users submit the claim
    voucher and cannot make the signer vouch, so unfixed third-party; the live BuxSwap vault owner can set a new
    claimer (named in the action). Refuter agreed; no corrections.'
- who: "reader-196"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim pays vault tokens on an ECDSA voucher from the fixed claimSigner; users submit it and cannot make the signer vouch, so unfixed third-party; all checks pass at block 26,438,999."
  claims: "51f6d8402c6697c5600caa3ceaa51fae37802ef460b68f5902cb8f0e252e3031"
related: []
---

## What happens

BuxSwapClaimer pays tokens from the BuxSwap vault to a caller with a voucher from one fixed claim signer; the signer has no code. If the signer takes real code, claims revert: the caller sends the call and cannot make the signer vouch; the signer does not lose. An EIP-7702 delegation still works.

## Evidence

- [BuxSwapClaimer.sol](https://etherscan.io/address/0x94836067243cadb3461ab2aa699ea208facfa68b#code) builds the claim hash from the caller, token, nonce, expiry and amount, recovers it with ECDSA and requires the result to equal claimSigner.
- [The constructor](https://etherscan.io/address/0x94836067243cadb3461ab2aa699ea208facfa68b#code) sets claimSigner once; the contract has no function to replace it and no upgrade function.
- [BuxSwapVault](https://etherscan.io/address/0x4809aafefe5a4cba12eece83411c3a3495fba3f0#code) pays the claim to the caller, is not paused at the block, and lets its owner set a new claimer or withdraw tokens.

## Reviewer notes

### Mechanism

claim (BuxSwapClaimer.sol 33-51) checks the nonce (40) and expiry (41), hashes (_msgSender(), token, nonce, expires, amount) (44-46) and requires isValidSignature (47). isValidSignature (53-62) adds the eth_sign prefix (58-60) and requires ECDSA.recover(signature) == claimSigner (61). recover (ECDSA.sol 102-106) calls ecrecover (169) and reverts on a zero answer (170-172, 27). On a match, claim marks the nonce used (48) and calls the vault's claim for the caller (50); the vault (BuxSwapVault.sol 86-100) accepts only its claimer (91) and transfers the token to the caller (96-99). claimSigner is written only in the constructor (20); no setter or upgrade replaces it and the contract is not a proxy. At the block claimSigner is 0xfe7c12a8c394c724fb060ec8c15516b15ff28cc1 (no code, nonce 0), buxswapContract is 0x4809aafefe5a4cba12eece83411c3a3495fba3f0 (not paused), owner is 0x44da678f4836ee3fae02ff0df11804f66114af32 (no code, nonce 37). Under EIP-8151, once the signer's account has real code ecrecover returns nothing for its signatures and valid claims fail. The caller is named in the voucher and sends the claim; the claimer never calls the signer's account, so its code cannot vouch: the claimant loses, not the signer (third-party). An EIP-7702 delegation still recovers. The vault owner can set a new claimer (BuxSwapVault.sol 103-105) or withdraw supported tokens (112-120), so nothing locks.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: isValidSignature is internal and only compares the ECDSA recovery, 0x1626ba7e is absent, and the claim path never calls the signer's account.
- Ruled out: a function replacing claimSigner: no setClaimSigner or setSigner selector, setBuxswapContract writes only the vault, and the source writes claimSigner only in the constructor.
- Ruled out: an upgrade path: not a proxy (EIP-1967 slots empty, no DELEGATECALL), no upgradeTo or upgradeToAndCall selector.
- Ruled out: the key empty or holding code: claimSigner() is 0xfe7c12a8c394c724fb060ec8c15516b15ff28cc1, with no code and nonce 0 at the block.
- Ruled out: a dormant path: the claimer has no pause function, the vault is not paused, and claim checks only the signed expiry and the used nonce.
- Ruled out: fixed gas to the precompile: Solidity's ecrecover built-in forwards all gas.
- Ruled out: a signature checked again after others relied on it (rated): the voucher is checked in the same call that uses it.
- Ruled out: the caller's own signature: the recovered address is the fixed claimSigner, not the caller.
- Ruled out: funds locked by the code: the vault's owner can set a new claimer or withdraw any supported token.
- Ruled out: other copies or code: the dossier records one copy and the verified source matches the runtime code.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
