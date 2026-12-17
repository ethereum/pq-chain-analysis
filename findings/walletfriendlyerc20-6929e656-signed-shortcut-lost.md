---
id: walletfriendlyerc20-6929e656-signed-shortcut-lost
format: 2
title: WalletFriendlyERC20 holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6929e6566e8ed192a4a4dd4e38910828a208336a'
  name: WalletFriendlyERC20
  code: verified
  code_url: https://etherscan.io/address/0x6929e6566e8ed192a4a4dd4e38910828a208336a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6762e80cda79bc6800f112213fa33e8ebd5e73e6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x6929e6566e8ed192a4a4dd4e38910828a208336a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x6929e6566e8ed192a4a4dd4e38910828a208336a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: permit-fn
  selector: '0x6929e6566e8ed192a4a4dd4e38910828a208336a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit entry point
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x6929e6566e8ed192a4a4dd4e38910828a208336a'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x6929e6566e8ed192a4a4dd4e38910828a208336a'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 42
  - 65
  has: function permit(
  says: permit builds the EIP-712 digest with the holder's nonce, recovers the signer and sets the allowance
  for:
  - evidence-1
  - what
- id: recover
  source: '0x6929e6566e8ed192a4a4dd4e38910828a208336a'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x6929e6566e8ed192a4a4dd4e38910828a208336a'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 60
  has: if (signer != owner) {
  says: the recovered address must equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x6929e6566e8ed192a4a4dd4e38910828a208336a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover-zero
  source: '0x6929e6566e8ed192a4a4dd4e38910828a208336a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 149
  - 151
  has: if (signer == address(0)) {
  says: an empty answer from the precompile becomes an invalid-signature revert
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x6929e6566e8ed192a4a4dd4e38910828a208336a'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 124
  has: address owner = _msgSender();
  says: approve takes the caller as the allowance owner, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-own
  call: '0x6929e6566e8ed192a4a4dd4e38910828a208336a'
  data: '0xd505accf000000000000000000000000e70a159bb4d2c1eddf3c733916296f3c1472e10e00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c4a38b050c637b47460dbe949b49f4d55fa44eeafeaced892290358957eca70db7b2a9c5362c5ff8160dfed0332abc684a411cd06c944e5b7f3be2d91a733cdca'
  is: 0x
  says: a permit for a fresh codeless account, signed by its own key, succeeds at the block
  for:
  - action
  - justification
  - what
- id: permit-foreign
  call: '0x6929e6566e8ed192a4a4dd4e38910828a208336a'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c4a38b050c637b47460dbe949b49f4d55fa44eeafeaced892290358957eca70db7b2a9c5362c5ff8160dfed0332abc684a411cd06c944e5b7f3be2d91a733cdca'
  reverts_with: '0x4b800e46'
  says: a permit naming another holder reverts with ERC2612InvalidSigner
  for:
  - notes
- id: approve-own
  call: '0x6929e6566e8ed192a4a4dd4e38910828a208336a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000cafE'
  - '1'
  from: '0x000000000000000000000000000000000000bEEF'
  is: true
  says: a direct approve from an account returns true without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0x6929e6566e8ed192a4a4dd4e38910828a208336a'
  fn: name()(string)
  is: Tether
  says: the token's name is Tether
  for:
  - evidence-3
  - what
- id: symbol
  call: '0x6929e6566e8ed192a4a4dd4e38910828a208336a'
  fn: symbol()(string)
  is: USDT
  says: the token's symbol is USDT
  for:
  - evidence-3
  - what
- id: tether-name
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: name()(string)
  is: Tether USD
  says: Tether's own token at this address is named Tether USD
  for:
  - evidence-3
  - what
- id: tether-symbol
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: symbol()(string)
  is: USDT
  says: Tether's own token carries the same symbol USDT
  for:
  - evidence-3
  - what
- id: supply
  call: '0x6929e6566e8ed192a4a4dd4e38910828a208336a'
  fn: totalSupply()(uint256)
  is: 1000000000000000000
  says: the token has a supply at this address
  for:
  - notes
- id: zero-balance
  call: '0x6929e6566e8ed192a4a4dd4e38910828a208336a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 0
  says: the zero address holds none of the supply
  for:
  - notes
- id: code
  code: '0x6929e6566e8ed192a4a4dd4e38910828a208336a'
  is: contract
  bytes: 5013
  says: the address runs its own 5,013-byte contract code
  for:
  - notes
- id: impl-slot
  storage: '0x6929e6566e8ed192a4a4dd4e38910828a208336a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-6929e656, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-153, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: WalletFriendlyERC20 at 0x6929e656 (on-chain name Tether, symbol USDT; not Tether''s own token at
    0xdac17f95, named Tether USD) is its own 5,013-byte contract with an empty EIP-1967 slot: permit recovers the
    holder with ECDSA/ecrecover and requires it to equal owner, with no ERC-1271 path, beside direct approve that
    sets the caller''s own allowance. A holder whose account takes real code loses permit only; approve stays and
    an EIP-7702 delegation keeps permit. Supply 1e18 base units, 6 decimals; holds no ETH or tokens. Migration notice
    PQ-19 INFORMATIONAL, liveness; refuter agreed.'
- who: "reader-153"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA/ecrecover and requires it to equal the holder, no ERC-1271, beside direct approve; name/symbol Tether/USDT differs from Tether USD at 0xdac17f95."
  claims: "8458fad677fdd69bed1d3b9c3a26b22375fd3223c54e44bf6895c80a6cbb66bf"
related: []
---

## What happens

This token names itself Tether (symbol USDT); Tether's own token, Tether USD, has the same symbol. It lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x6929e6566e8ed192a4a4dd4e38910828a208336a#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x6929e6566e8ed192a4a4dd4e38910828a208336a#code) sets the caller's own allowance without a signature; a simulated approve returns true.
- [name and symbol](https://etherscan.io/address/0x6929e6566e8ed192a4a4dd4e38910828a208336a#code) read Tether and USDT; Tether's own token at another address is named Tether USD with the same symbol.

## Reviewer notes

### Mechanism

permit (@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol, lines 42-65) checks the deadline, builds the EIP-712 Permit digest with the holder's nonce (lines 51-57), recovers the signer with ECDSA.recover (line 59) and requires the recovered address to equal the holder (line 60) before setting the allowance (line 64). ECDSA.recover calls the ecrecover precompile (ECDSA.sol, line 148) and turns an empty answer into an invalid-signature revert (lines 149-151). approve (@openzeppelin/contracts/token/ERC20/ERC20.sol, lines 120-124) sets the caller's own allowance with no signature. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its permit reverts; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the runtime code, and permit has no such branch (lines 42-65).
- Ruled out: another signed function left out of this card: permit is the only function in the verified source that recovers a signature, and the ECDSA library is the only caller of ecrecover.
- Ruled out: an unused copy: this address is its own 5,013-byte contract, its EIP-1967 implementation slot is empty, totalSupply() is 1,000,000,000,000,000,000 base units and the zero address holds none.
- Ruled out: a different token from Tether's own: this address reads name Tether and symbol USDT, while Tether's own token at 0xdac17f958d2ee523a2206206994597c13d831ec7 is named Tether USD with the same symbol; the header name is the contract's own name, WalletFriendlyERC20.
- Ruled out: a closed signed path: at the block a simulated permit for a fresh codeless account, signed by its own key, succeeds, and a permit naming another holder reverts with ERC2612InvalidSigner.
- Ruled out: a failure with nobody migrating: permit is checked and used in the same call, no party holds a signature the token checks later, and ecrecover is called as a builtin with no gas amount fixed (ECDSA.sol, line 148).
- Ruled out: a direct path that does not exist: approve is the standard ERC-20 function and sets the caller's own allowance (ERC20.sol, lines 120-124); a simulated approve returns true.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
