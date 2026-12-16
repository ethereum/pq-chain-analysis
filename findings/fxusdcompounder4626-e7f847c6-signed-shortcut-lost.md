---
id: fxusdcompounder4626-e7f847c6-signed-shortcut-lost
format: 2
title: Aladdin fxUSD holders lose permit once their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe7f847c62025ed672cfc57c244d16f76f8eac66d'
  name: FxUSDCompounder4626
  code: verified
  code_url: https://etherscan.io/address/0xa1013d9ec8073d51fee9ea35b3225d0ebc2b47d7#code
  proxy_of: '0xa1013d9ec8073d51fee9ea35b3225d0ebc2b47d7'
  copies: 1
  upgradeable: 'yes'
  admin: '0x12b1326459d72f2ab081116bf27ca46cd97762a0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to set any allowance they need with approve before moving their account to real code.
evidence_level: source
checks:
- id: inherits
  source: '0xa1013d9ec8073d51fee9ea35b3225d0ebc2b47d7'
  file: contracts/concentrator/fx-protocol/FxUSDCompounder4626.sol
  line: 14
  has: contract FxUSDCompounder4626 is ERC20PermitUpgradeable, IERC4626Upgradeable {
  says: this contract is an ERC-4626 vault token that includes the permit extension
  for:
  - what
- id: name
  call: '0xe7f847c62025ed672cfc57c244d16f76f8eac66d'
  fn: name()(string)
  is: Aladdin fxUSD
  says: the token's name at the block is Aladdin fxUSD
  for:
  - what
- id: symbol
  call: '0xe7f847c62025ed672cfc57c244d16f76f8eac66d'
  fn: symbol()(string)
  is: afxUSD
  says: the token's symbol at the block is afxUSD
  for:
  - notes
- id: supply
  call: '0xe7f847c62025ed672cfc57c244d16f76f8eac66d'
  fn: totalSupply()(uint256)
  is: 0
  says: the token has zero supply at the block
  for:
  - evidence-3
  - what
- id: impl-slot
  storage: '0xe7f847c62025ed672cfc57c244d16f76f8eac66d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a1013d9ec8073d51fee9ea35b3225d0ebc2b47d7'
  says: the EIP-1967 implementation slot names the code this proxy runs
  for:
  - what
- id: admin-slot
  storage: '0xe7f847c62025ed672cfc57c244d16f76f8eac66d'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000012b1326459d72f2ab081116bf27ca46cd97762a0'
  says: the EIP-1967 admin slot names the proxy's admin, so the proxy is upgradeable
  for:
  - what
- id: slot0
  storage: '0xe7f847c62025ed672cfc57c244d16f76f8eac66d'
  slot: 0
  is: 1
  says: the proxy's initializer has run (slot 0 is 1), so initialize cannot be called again
  for:
  - what
- id: impl-slot0
  storage: '0xa1013d9ec8073d51fee9ea35b3225d0ebc2b47d7'
  slot: 0
  is: 0
  says: the implementation contract itself is not initialized; this proxy is the address in use
  for:
  - notes
- id: proxy-code
  code: '0xe7f847c62025ed672cfc57c244d16f76f8eac66d'
  is: contract
  bytes: 2091
  says: this address holds the proxy's runtime code
  for:
  - what
- id: permit-fn
  selector: '0xa1013d9ec8073d51fee9ea35b3225d0ebc2b47d7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation runtime code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xa1013d9ec8073d51fee9ea35b3225d0ebc2b47d7'
  fn: approve(address,uint256)
  says: the implementation runtime code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0xa1013d9ec8073d51fee9ea35b3225d0ebc2b47d7'
  has: 1626ba7e
  absent: true
  says: the implementation code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xa1013d9ec8073d51fee9ea35b3225d0ebc2b47d7'
  has: 20c13b0b
  absent: true
  says: the implementation code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xa1013d9ec8073d51fee9ea35b3225d0ebc2b47d7'
  file: '@openzeppelin/contracts-upgradeable-v4/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xa1013d9ec8073d51fee9ea35b3225d0ebc2b47d7'
  file: '@openzeppelin/contracts-upgradeable-v4/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the holder named in the permit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0xa1013d9ec8073d51fee9ea35b3225d0ebc2b47d7'
  file: '@openzeppelin/contracts-upgradeable-v4/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 65
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: permit's only time check is the deadline the caller supplies
  for:
  - notes
- id: ecrecover
  source: '0xa1013d9ec8073d51fee9ea35b3225d0ebc2b47d7'
  file: '@openzeppelin/contracts-upgradeable-v4/utils/cryptography/ECDSAUpgradeable.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery goes through the ecrecover precompile
  for:
  - what
- id: approve-body
  source: '0xa1013d9ec8073d51fee9ea35b3225d0ebc2b47d7'
  file: '@openzeppelin/contracts-upgradeable-v4/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 145
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) { address owner
    = _msgSender(); _approve(owner, spender, amount); return true; }
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-call
  call: '0xe7f847c62025ed672cfc57c244d16f76f8eac66d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 2000000000
  - 28
  - '0xc200bb63b7fe51a35c15b6d56b22969dadbaceeacd8cec7013a321f1b3bd4e49'
  - '0x784ad138b3fa8e63da0abf795f793009506cab029eee5b67d1129738a2910ac2'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: 0x
  says: a valid ECDSA permit signed by the named holder is accepted at the block
  for:
  - what
- id: approve-call
  call: '0xe7f847c62025ed672cfc57c244d16f76f8eac66d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: true
  says: a plain account approves by a direct call at the block
  for:
  - action
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e7f847c6, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This address is the initialized EIP-1967 proxy named Aladdin fxUSD (symbol afxUSD), running the
    implementation 0xa1013d9ec8073d51fee9ea35b3225d0ebc2b47d7 (that implementation address was removed as not affected
    on its own). The implementation''s code inherits an ECDSA permit that recovers the signer and requires it to
    equal the holder, with no ERC-1271 selector in the runtime code, beside approve, which sets the caller''s own
    allowance by a direct call; a valid permit call succeeds at the block. A holder whose account takes real code
    loses permit; an EIP-7702 delegation keeps working. The token has zero supply at the block, stated as dormancy,
    and the signed path is open. Migration notice, PQ-19, INFORMATIONAL (the study''s LOW is replaced). The fix
    is a notice: use approve directly once the account takes real code. The refuter agreed without objection.'
- who: "reader-121"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and checks settle it: the proxy delegates to 0xa1013d9e, permit recovers with ECDSA and requires the holder with no ERC-1271 path, approve acts directly, and a valid permit succeeds."
  claims: "a98b63d20e6ef5fbcfcdc3c85ced9194b15c6f5d71adc0cf6d0df3ed226bccfb"
related: []
---

## What happens

Aladdin fxUSD is an upgradeable ERC-4626 vault token. A holder sets an allowance with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The token has zero supply at the block; permit is open.

## Evidence

- [permit](https://etherscan.io/address/0xa1013d9ec8073d51fee9ea35b3225d0ebc2b47d7#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xa1013d9ec8073d51fee9ea35b3225d0ebc2b47d7#code) sets the caller's own allowance without a signature.
- [totalSupply](https://etherscan.io/address/0xe7f847c62025ed672cfc57c244d16f76f8eac66d) is 0 at the block, so no shares are outstanding.

## Reviewer notes

### Mechanism

permit (ERC20PermitUpgradeable.sol, lines 56-75) checks the caller's deadline (line 65), builds the EIP-712 digest with the holder's next nonce (lines 67-69), recovers the signer with ECDSAUpgradeable.recover (line 71; ECDSAUpgradeable.sol line 139 calls the ecrecover precompile with all remaining gas), and reverts unless the signer equals the named owner (line 72) before _approve sets the allowance (line 74). approve (ERC20Upgradeable.sol, lines 141-145) sets the caller's own allowance with no signature. Nothing calls the holder's account: neither ERC-1271 selector is in the implementation's runtime code. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. The address is an EIP-1967 proxy: its implementation slot names 0xa1013d9ec8073d51fee9ea35b3225d0ebc2b47d7 (FxUSDCompounder4626), slot 0 is 1 (initialized), and the admin slot names 0x12b1326459d72f2ab081116bf27ca46cd97762a0. At the block the proxy answers name Aladdin fxUSD, symbol afxUSD and totalSupply 0; a valid permit call succeeds, so the signed path is open while the token is dormant.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with real code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's runtime code, and permit has no such branch (ERC20PermitUpgradeable.sol lines 56-75).
- Ruled out: another signed function: the verified source's only signature recovery is permit's; the rest of FxUSDCompounder4626 is ERC-4626 deposit, redeem, mint, withdraw, wrap and unwrap by direct call.
- Ruled out: a fixed gas amount on the recovery (a rated issue beside this notice): ECDSAUpgradeable calls the ecrecover builtin, which forwards all remaining gas, and the dossier holds no replay of a transaction at this address.
- Ruled out: not-affected because unused: totalSupply() is 0 at the block, but the proxy is initialized (slot 0 is 1, name Aladdin fxUSD and symbol afxUSD set), a valid permit call is accepted at the block, and the implementation slot names the verified code; the card states the dormancy.
- Ruled out: an implementation-only copy: the implementation at 0xa1013d9ec8073d51fee9ea35b3225d0ebc2b47d7 has slot 0 = 0 and no name, so it is not initialized; this proxy is the initialized address in use and the card is about it alone.
- Ruled out: a different root issue: the recovered address is the holder named in the call, not a stored signer, and a direct approve sets the same allowance, so this is the signed-shortcut notice.
- Ruled out: a signature another party holds and the contract checks later: permit is checked in the same call that uses it; approve is a direct call by the holder.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
