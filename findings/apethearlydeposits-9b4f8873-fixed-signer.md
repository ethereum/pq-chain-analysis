---
id: apethearlydeposits-9b4f8873-fixed-signer
format: 2
title: APEth early deposits stop if the fixed verifier key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the verifier's account takes real code; no setter or upgrade can replace that key.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9b4f8873090fcb3b9d5e562afcdcbdf30228f301'
  name: APEthEarlyDeposits
  project: aqua-patina
  code: verified
  code_url: https://etherscan.io/address/0x9b4f8873090fcb3b9d5e562afcdcbdf30228f301#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc8b3ba310dac330e1fd394021b3ca5747bb3b3e7'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the verifier account free of real code; changing its key takes a new deposit contract.
evidence_level: source
checks:
- id: deposit-req
  source: '0x9b4f8873090fcb3b9d5e562afcdcbdf30228f301'
  file: src/APEthEarlyDeposits.sol
  line: 97
  has: require(verify(_deposit, _signature), "invalid signature");
  says: a deposit requires the voucher check to pass
  for:
  - evidence-1
  - what
- id: bound-to-sender
  source: '0x9b4f8873090fcb3b9d5e562afcdcbdf30228f301'
  file: src/APEthEarlyDeposits.sol
  line: 96
  has: 'EarlyDeposit memory _deposit = EarlyDeposit({sender: msg.sender});'
  says: the voucher names the caller, so the depositor sends the deposit
  for:
  - what
- id: compare
  source: '0x9b4f8873090fcb3b9d5e562afcdcbdf30228f301'
  file: src/APEthEarlyDeposits.sol
  line: 174
  has: return recoveredAddress == verifierAddress;
  says: the recovered address must equal the stored verifier key
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x9b4f8873090fcb3b9d5e562afcdcbdf30228f301'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the voucher is recovered with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: zero-fails
  source: '0x9b4f8873090fcb3b9d5e562afcdcbdf30228f301'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 143
  - 144
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: an empty recovery is an invalid signature, so recover reverts
  for:
  - what
- id: ctor
  source: '0x9b4f8873090fcb3b9d5e562afcdcbdf30228f301'
  file: src/APEthEarlyDeposits.sol
  line: 75
  has: verifierAddress = _verifierAddress;
  says: the constructor writes the verifier key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0x9b4f8873090fcb3b9d5e562afcdcbdf30228f301'
  file: src/APEthEarlyDeposits.sol
  lines:
  - 106
  - 110
  has: 'msg.sender.call{value: amount}'
  says: withdraw pays the caller's deposit back without any signature
  for:
  - evidence-3
- id: signup-signer
  source: '0x9b4f8873090fcb3b9d5e562afcdcbdf30228f301'
  file: src/APEthEarlyDeposits.sol
  line: 148
  has: used by the signer account during the signup
  says: the verifier key signs vouchers in the team's signup
  for:
  - action
- id: team
  source: '0x9b4f8873090fcb3b9d5e562afcdcbdf30228f301'
  file: src/APEthEarlyDeposits.sol
  line: 10
  has: Aqua Patina - A Product of AVADO AG
  says: the verified source names Aqua Patina as its author
  for:
  - project
- id: verifier
  call: '0x9b4f8873090fcb3b9d5e562afcdcbdf30228f301'
  fn: verifierAddress()(address)
  is: '0xceb8ab713ec193da1e826ab8948def8a27544862'
  says: the stored verifier key at the block
  for:
  - evidence-2
  - what
- id: verifier-code
  code: '0xceb8ab713ec193da1e826ab8948def8a27544862'
  is: empty
  says: the verifier account has no code at the block
  for:
  - action
  - what
- id: verifier-nonce
  nonce: '0xceb8ab713ec193da1e826ab8948def8a27544862'
  is: 0
  says: the verifier account has never sent a transaction; it signs off chain
  for:
  - notes
- id: apeth-set
  call: '0x9b4f8873090fcb3b9d5e562afcdcbdf30228f301'
  fn: _APETH()(address)
  is: '0xaaaaaaabc6cbc3a1fd3a0fe0fdec43251c6562f5'
  says: the APEth token address has been set
  for:
  - what
- id: apeth-bal
  call: '0xaaaaaaabc6cbc3a1fd3a0fe0fdec43251c6562f5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9b4f8873090fcb3b9d5e562afcdcbdf30228f301'
  is: 0
  says: the contract holds no APEth
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9b4f8873090fcb3b9d5e562afcdcbdf30228f301'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: deposit-sel
  selector: '0x9b4f8873090fcb3b9d5e562afcdcbdf30228f301'
  fn: deposit(bytes)
  says: the deposit function is in the runtime code
  for:
  - notes
- id: no-set-verifier
  selector: '0x9b4f8873090fcb3b9d5e562afcdcbdf30228f301'
  fn: setVerifier(address)
  absent: true
  says: no setVerifier function
  for:
  - evidence-2
  - justification
  - what
- id: no-set-verifier-address
  selector: '0x9b4f8873090fcb3b9d5e562afcdcbdf30228f301'
  fn: setVerifierAddress(address)
  absent: true
  says: no setVerifierAddress function
  for:
  - evidence-2
  - justification
- id: no-upgrade
  selector: '0x9b4f8873090fcb3b9d5e562afcdcbdf30228f301'
  fn: upgradeTo(address)
  absent: true
  says: no upgrade function in the runtime code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x9b4f8873090fcb3b9d5e562afcdcbdf30228f301'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the runtime code
  for:
  - notes
- id: amended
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
- who: r-0x9b4f8873, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-197, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: APEthEarlyDeposits takes ETH deposits only with an EIP-712 voucher recovering to a verifier key set
    once in the constructor. Kept as PQ-17 fixed-signer, INFORMATIONAL, impact liveness (withdrawals and the owner''s
    bulk mint need no signature; it holds no ETH), unfixed third-party: depositors send the voucher and cannot make
    the key vouch (PQ-17 rulings of 2026-12-19). Project aqua-patina from the verified @author line. The refuter
    agreed; no corrections by the reader.'
- who: "reader-197"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deposit (APEthEarlyDeposits.sol:95-100) needs a voucher matching verifierAddress, set only in the constructor (75); no setter, upgrade or 1271; users can't make the key vouch"
  claims: "961956a7a9ee20ab027acb422d92b85a433487003ef07742fa793a776676f8fe"
related: []
---

## What happens

Deposits need a voucher that recovers to a verifier key set at deployment; deposits are open and the contract holds no ETH. If that key's account takes real code, deposits revert: the depositor sends the call, so the key cannot vouch, and nothing replaces it. EIP-7702 still works.

## Evidence

- [verify](https://etherscan.io/address/0x9b4f8873090fcb3b9d5e562afcdcbdf30228f301#code) recovers the deposit voucher with ECDSA and requires it to match the stored verifier key.
- [The constructor](https://etherscan.io/address/0x9b4f8873090fcb3b9d5e562afcdcbdf30228f301#code) writes the verifier key; the contract has no function to replace it and no upgrade function.
- [withdraw](https://etherscan.io/address/0x9b4f8873090fcb3b9d5e562afcdcbdf30228f301#code) pays a depositor's balance back with no signature, so a migrated key locks no deposit.

## Reviewer notes

### Mechanism

deposit (APEthEarlyDeposits.sol 95-100) builds EarlyDeposit{sender: msg.sender} (96) and requires verify (97) before crediting deposits[msg.sender]. verify (168-175) gets the EIP-712 digest from this.generateHash, passes it to recover (180-189), which wraps it with toEthSignedMessageHash and calls OpenZeppelin 5.0 ECDSA.recover; tryRecover calls ecrecover (ECDSA.sol 142) and returns InvalidSignature on a zero answer (143-144), so recover reverts. The result must equal verifierAddress (174). verifierAddress is written only in the constructor (75); the contract is not a proxy and has no setter or upgrade, so a new deployment is the only way to change the key. At the block the key is 0xceb8ab713ec193da1e826ab8948def8a27544862, with no code and nonce 0 (it signs off chain, presumed live). Under EIP-8151 a key account with real code recovers to nothing and every deposit reverts; an EIP-7702 delegation still recovers. Amended text: the voucher is bound to and sent by the depositor, and the verifier's code never runs in that call, so it cannot vouch: users lose, not the signer (third-party). No funds lock: withdraw (106-112) needs no signature and the owner's mintAPEthBulk (127-135) moves deposits to APEth without one. _APETH is set to 0xaaaaaaabc6cbc3a1fd3a0fe0fdec43251c6562f5; the contract holds no ETH and no APEth at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a verifier with code: the code holds no 1626ba7e selector and verify never asks the key's account.
- Ruled out: a setter or upgrade for the key: setVerifier and setVerifierAddress selectors are absent, upgradeTo is absent, and the source writes verifierAddress only in the constructor; the owner's functions (updateAPEth, mintAPEthBulk, Ownable's) never touch it.
- Ruled out: the key already holding code or being unset: it is a code-free account at the block.
- Ruled out: a dormant path: deposit has no pause, cap or window; only the voucher check guards it.
- Ruled out: fixed gas to the precompile: Solidity's ecrecover in OpenZeppelin's ECDSA forwards all gas.
- Ruled out: funds locked by a migrated key: withdraw and the owner's mintAPEthBulk need no voucher.
- Ruled out: a direct path into the deposit: receive and fallback revert (lines 81-87), so a voucher is the only way to deposit.
- Ruled out: a voucher another party already acted on (a rated finding): the depositor gives nothing up for the voucher; if the key migrates the deposit simply fails and earlier deposits stay withdrawable.
- Ruled out: other tokens the contract may hold: only ETH and APEth were read, so the card does not say it holds nothing.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
