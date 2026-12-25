---
id: contract-06fa95bc-7702-own-key-only
format: 2
title: FrxSocialAccount account's own signatures stop counting if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the delegation.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x06fa95bc11fd6d98e7b30be156a65c09a8ea6f7c'
  code: verified
  code_url: https://etherscan.io/address/0xa276f84dfc9c54481e41fe54cbf4d6b160b6589a#code
  copies: 1
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or move what the account holds, before giving this account real code.
evidence_level: source
checks:
- id: deleg
  code: '0x06fa95bc11fd6d98e7b30be156a65c09a8ea6f7c'
  is: delegation
  target: '0xa276f84dfc9c54481e41fe54cbf4d6b160b6589a'
  says: the account's code is an EIP-7702 delegation to the verified FrxSocialAccount logic
  for:
  - action
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x06fa95bc11fd6d98e7b30be156a65c09a8ea6f7c'
  is: 2
  says: 'the account has a nonce of 2: an EOA that has sent transactions'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x06fa95bc11fd6d98e7b30be156a65c09a8ea6f7c'
  is: '1000000000000000'
  says: the account holds 0.001 ETH
  for:
  - evidence-3
- id: name
  source: '0xa276f84dfc9c54481e41fe54cbf4d6b160b6589a'
  file: src/FrxAccount.sol
  line: 49
  has: contract FrxSocialAccount is EIP712, NoncesUpgradeable, SignerEIP7702 {
  says: the verified logic is FrxSocialAccount, built on OpenZeppelin's SignerEIP7702
  for:
  - what
- id: own
  source: '0xa276f84dfc9c54481e41fe54cbf4d6b160b6589a'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/signers/SignerEIP7702.sol
  lines:
  - 22
  - 23
  has: return address(this) == recovered && err == ECDSA.RecoverError.NoError;
  says: a signature is valid only when ECDSA recovers the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: exec
  source: '0xa276f84dfc9c54481e41fe54cbf4d6b160b6589a'
  file: src/FrxAccount.sol
  lines:
  - 176
  - 184
  has: if (!_rawSignatureValidation(_hashTypedDataV4(structHash), signature)) revert InvalidSignature();
  says: execute runs a call only after that own-key signature check
  for:
  - evidence-1
  - what
- id: erc1271
  source: '0xa276f84dfc9c54481e41fe54cbf4d6b160b6589a'
  file: src/FrxAccount.sol
  line: 159
  has: 'return _rawSignatureValidation(_hash, _signature) ? EIP1271_MAGIC_VALUE : EIP1271_INVALID;'
  says: the account's ERC-1271 reply uses the same own-key check
  for:
  - what
- id: rescue
  source: '0xa276f84dfc9c54481e41fe54cbf4d6b160b6589a'
  file: src/FrxAccount.sol
  lines:
  - 212
  - 215
  has: if (_getRecoveryHash() != keccak256(abi.encode(preImage))) revert IncorrectRecoveryPhrase();
  says: rescue runs a call for the account when the guardian presents a preimage of the stored hash
  for:
  - evidence-2
  - what
- id: guardian
  source: '0xa276f84dfc9c54481e41fe54cbf4d6b160b6589a'
  file: src/FrxAccount.sol
  line: 64
  has: address public constant RECOVERY_GUARDIAN = 0x3039de14f6A9D6D5b94027fF75704C8827d0C3cE;
  says: the guardian is one address fixed in the code
  for:
  - evidence-2
  - what
- id: hashset
  storage: '0x06fa95bc11fd6d98e7b30be156a65c09a8ea6f7c'
  slot: '0xbc42df2d9ed7a3ac592aa9a5572ea432ae916266d82000fc57e5bed2e2e094cd'
  is: '0x805dc8973ad04df3f1195bda4e1a00894dbedce0288eb8c6a3bf8d228616489e'
  says: this account's recovery hash is set (non-zero)
  for:
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-06fa95bc, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. 0x06fa95bc is a user account (nonce 2, 0.001 ETH) delegated by EIP-7702
    to FrxSocialAccount, whose signed execute and ERC-1271 reply count a signature only when it recovers to the
    account itself (SignerEIP7702 lines 22-23), with no fixed gas: if the account took this logic as real code those
    signatures would stop counting, while the delegation keeps working, so PQ-20, INFORMATIONAL. Impact is liveness,
    not funds-locked, because rescue can still move the funds with the code-fixed guardian (no code, presumed live)
    and the account''s recovery secret, which is set. Project left empty. The refuter agreed with no objections.
    No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute (FrxAccount.sol:176-184) and isValidSignature (:159) accept only a signature recovering address(this) (SignerEIP7702:22-23); node shows the 7702 delegation, nonce 2, recovery hash set"
  claims: "6e9fa35e18e9f1c536ed4ca5c82307ce11ef5ad1d2dc0b66174caa26a064939a"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "372efa014f1df135aa54f27fb1a882b36fafcf264f67d64cccdfa1beb455598f"
related: []
---

## What happens

This account runs FrxSocialAccount logic through an EIP-7702 delegation, which keeps working. Its signed execute and ERC-1271 reply accept only a signature that recovers to the account itself. As real code it could not sign or send; only a fixed guardian with its recovery secret could move funds.

## Evidence

- The [verified logic](https://etherscan.io/address/0xa276f84dfc9c54481e41fe54cbf4d6b160b6589a#code) accepts a signature only when it recovers to the account's own address.
- Its [rescue](https://etherscan.io/address/0xa276f84dfc9c54481e41fe54cbf4d6b160b6589a#code) lets one fixed guardian run calls for the account with its recovery secret, which this account has set.
- The [account](https://etherscan.io/address/0x06fa95bc11fd6d98e7b30be156a65c09a8ea6f7c) delegates to this logic, has a nonce of 2 and holds 0.001 ETH.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 2) whose code is the EIP-7702 indicator to FrxSocialAccount 0xa276...589a. execute (FrxAccount.sol 176-185) builds an EIP-712 hash with a sequential nonce (getNextNonce is 1, so one signed execute has run) and requires _rawSignatureValidation, which (SignerEIP7702 line 23) is true only when ECDSA recovers address(this). isValidSignature (line 159) uses the same check. No stored key exists. The only other path that moves funds is rescue (212-217): msg.sender must be the constant RECOVERY_GUARDIAN 0x3039...c3cE and present a preimage of the hash stored at keccak(abi.encode(keccak(abi.encode(address(this))))); that slot is set for this account. Only the account itself can rotate that hash after the first set (initialize, 138-142), which it reaches through execute. As a delegation it keeps recovering under EIP-8151. If the account took this logic as real code, its own key would recover nothing and EIP-3607 would stop it sending, so execute and rotation die; funds then move only through the guardian with the secret.

### Checks

- Header facts: this address alone, at block 26,438,999; no other account delegates to its delegate.
- Ruled out: funds-locked: rescue (lines 212-217) moves funds without a signature when the guardian presents the recovery secret, and the account's recovery hash is set; impact is liveness of the holder's own path, not a lock.
- Ruled out: erc1271: no path asks a signer with code; isValidSignature itself recovers only the account's own key (line 159, SignerEIP7702 line 23).
- Ruled out: breaks-by-itself: ECDSA.tryRecover calls the ecrecover builtin with all gas (ECDSA.sol line 190); no fixed gas amount. No replays listed.
- Ruled out: unused-implementation: this row is the delegating account itself (nonce 2, 0.001 ETH), not the logic.
- Ruled out: guardian: an address with no code and nonce 0 at the block; presumed live; who holds it is not shown by any check, so the card does not name it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 3 -> 1, every account on the delegate at block 26,438,999 (#3670).
