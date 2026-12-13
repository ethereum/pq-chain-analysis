---
id: pendleprincipaltoken-046ffbc0-signed-shortcut-lost
format: 2
title: Pendle PT-vETH-WETH-26SEP2024 holders lose permit when accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x046ffbc0458a409fe5b7e3053bdbed8a98681bc8'
  name: PendlePrincipalToken
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0x046ffbc0458a409fe5b7e3053bdbed8a98681bc8#code
  copies: 38
  family: 1f9016788b4c286d7a4c7d080dd9ebfc
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve directly instead of signing a permit once their accounts take real code.
evidence_level: source
checks:
- id: permit-sel
  selector: '0x046ffbc0458a409fe5b7e3053bdbed8a98681bc8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  for:
  - what
- id: permit-fn
  source: '0x046ffbc0458a409fe5b7e3053bdbed8a98681bc8'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 36
  has: function permit(
  says: permit is defined in this contract's verified source
  for:
  - evidence-1
  - what
- id: recover
  source: '0x046ffbc0458a409fe5b7e3053bdbed8a98681bc8'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 53
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with OpenZeppelin's ECDSA library
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x046ffbc0458a409fe5b7e3053bdbed8a98681bc8'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 54
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set-allowance
  source: '0x046ffbc0458a409fe5b7e3053bdbed8a98681bc8'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 56
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - notes
- id: deadline
  source: '0x046ffbc0458a409fe5b7e3053bdbed8a98681bc8'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 45
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: permit's only time check is the caller's deadline, not the token's expiry
  for:
  - notes
- id: ecrecover
  source: '0x046ffbc0458a409fe5b7e3053bdbed8a98681bc8'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 157
  - 159
  has: address signer = ecrecover(hash, v, r, s);
  says: the library's recovery is the ecrecover precompile; a zero result is an error
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0x046ffbc0458a409fe5b7e3053bdbed8a98681bc8'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve
  for:
  - evidence-2
  - what
- id: approve-caller
  source: '0x046ffbc0458a409fe5b7e3053bdbed8a98681bc8'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  line: 146
  has: address owner = _msgSender();
  says: approve acts for the caller, not for an address named in a signature
  for:
  - evidence-2
  - what
- id: approve-set
  source: '0x046ffbc0458a409fe5b7e3053bdbed8a98681bc8'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  line: 147
  has: _approve(owner, spender, amount);
  says: approve sets that caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x046ffbc0458a409fe5b7e3053bdbed8a98681bc8'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x046ffbc0458a409fe5b7e3053bdbed8a98681bc8'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: expiry
  call: '0x046ffbc0458a409fe5b7e3053bdbed8a98681bc8'
  fn: expiry()(uint256)
  is: '1727308800'
  says: the token's expiry is 26 September 2024
  for:
  - evidence-3
- id: expired
  call: '0x046ffbc0458a409fe5b7e3053bdbed8a98681bc8'
  fn: isExpired()(bool)
  is: true
  says: the token is past its expiry at the block
  for:
  - evidence-3
  - what
- id: supply
  call: '0x046ffbc0458a409fe5b7e3053bdbed8a98681bc8'
  fn: totalSupply()(uint256)
  is: '6508808567981218'
  says: 6,508,808,567,981,218 base units are outstanding at the block
  for:
  - evidence-3
  - what
- id: decimals
  call: '0x046ffbc0458a409fe5b7e3053bdbed8a98681bc8'
  fn: decimals()(uint8)
  is: 18
  says: 18 decimals, so the outstanding supply is about 0.0065 tokens
  for:
  - evidence-3
  - what
- id: not-burnt
  call: '0x046ffbc0458a409fe5b7e3053bdbed8a98681bc8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '0'
  says: the zero address holds none of the supply, so a real holder holds the remainder
  for:
  - notes
- id: name
  call: '0x046ffbc0458a409fe5b7e3053bdbed8a98681bc8'
  fn: name()(string)
  is: PT vETH-WETH_BalancerLP Aura 26SEP2024
  says: the token's name at the block
  for:
  - notes
- id: yt
  call: '0x046ffbc0458a409fe5b7e3053bdbed8a98681bc8'
  fn: YT()(address)
  is: '0xbf3adc8976917574dd8fc3363884167f58f9ad79'
  says: the token was initialized with its yield token
  for:
  - notes
- id: code-size
  code: '0x046ffbc0458a409fe5b7e3053bdbed8a98681bc8'
  is: contract
  bytes: 8032
  says: the verified code itself runs at this address
  for:
  - notes
- id: no-proxy
  storage: '0x046ffbc0458a409fe5b7e3053bdbed8a98681bc8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: no-beacon
  storage: '0x046ffbc0458a409fe5b7e3053bdbed8a98681bc8'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: 0
  says: the EIP-1967 beacon slot is empty, so this address is not a proxy
  for:
  - notes
- id: delegation
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns the recovered address for empty code or an EIP-7702 delegation only
  for:
  - action
  - justification
  - what
- id: team-source
  source: '0x046ffbc0458a409fe5b7e3053bdbed8a98681bc8'
  file: contracts/pendle/contracts/core/YieldContracts/PendlePrincipalToken.sol
  line: 14
  has: contract PendlePrincipalToken is PendleERC20Permit
  says: the verified source names this contract PendlePrincipalToken
  for:
  - project
  - what
- id: team-repo
  ref: https://github.com/pendle-finance/pendle-core-v2-public/blob/82e69f0b2279c85f250a87cb0fe16a2b432ebb72/contracts/core/YieldContracts/PendlePrincipalToken.sol
  says: Pendle's own repository holds PendlePrincipalToken.sol, this contract's source file
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x046ffbc0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A Pendle principal token of the expired vETH-WETH Balancer LP Aura market (26SEP2024): permit
    recovers the holder with ECDSA and requires the owner named in the call (PendleERC20Permit.sol 53-54), approve
    sets the same allowance for the caller without a signature (PendleERC20.sol 146-147), and neither ERC-1271 selector
    is in the code. PQ-19, INFORMATIONAL from LOW: only the signed shortcut is lost, and only by the holder moving
    its own account to real code. It is in use: 8,032 bytes of verified code at the address, the EIP-1967 slots
    empty, initialized with its yield token, expiry 1727308800 (past) and 6,508,808,567,981,218 base units outstanding,
    so the card states the expiry. The row''s explorer label names a different Pendle market than this token''s
    own name() at the block, so the card leaves contract.label empty; the 37 other addresses running this code are
    each their own PT and the card is this address alone. Refuter agreed with no objection.'
- who: "reader-63"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires the owner named in the call (PendleERC20Permit.sol 53-54), approve is the direct twin (PendleERC20.sol 146-147), no ERC-1271 selector, and the token is expired with about 0.0065 tokens outstanding"
  claims: "0150be60446e18b95ed923420f9c515c464d3413bddc3960a34caf80ae90ebfc"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks re-ran clean: ECDSA.recover must equal the owner named (PendleERC20Permit.sol:53-54), no 1271 selector in 8,032 bytes, and direct approve (PendleERC20.sol:146-147) survives real code"
  claims: "0150be60446e18b95ed923420f9c515c464d3413bddc3960a34caf80ae90ebfc"
related: []
---

## What happens

This expired Pendle principal token lets a holder set an allowance by signed permit or by calling approve. The permit takes only the owner's ECDSA signature. A holder whose account takes real code loses it but can still call approve; an EIP-7702 delegation keeps working. About 0.0065 tokens remain.

## Evidence

- [permit](https://etherscan.io/address/0x046ffbc0458a409fe5b7e3053bdbed8a98681bc8#code) recovers the signer with ECDSA and requires it to equal the owner named in the call; the code never asks the owner's account.
- [approve](https://etherscan.io/address/0x046ffbc0458a409fe5b7e3053bdbed8a98681bc8#code) sets the caller's own allowance with no signature.
- The token [expired](https://etherscan.io/address/0x046ffbc0458a409fe5b7e3053bdbed8a98681bc8#readContract) on 26 September 2024, and about 0.0065 tokens remain outstanding.

## Reviewer notes

### Mechanism

PendleERC20Permit.permit (PendleERC20Permit.sol lines 36-57) hashes the EIP-712 Permit struct with the owner's nonce, recovers the signer with OpenZeppelin's ECDSA.recover (ECDSA.sol line 157 calls the ecrecover precompile; a zero result reverts) and requires the recovered address to equal the owner named in the call (line 54) before setting the allowance (line 56). The code never asks the owner's account: neither ERC-1271 selector is in the runtime code. Under EIP-8151 the precompile returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. PendleERC20.approve (lines 145-149) sets the allowance of msg.sender with no signature, so the same act stays open by a direct call. The token is the principal token of the vETH-WETH Balancer LP Aura market maturing 26 September 2024 (expiry 1727308800); isExpired() is true and totalSupply() is 6,508,808,567,981,218 base units (about 0.0065 tokens) at the block. It was initialized with its yield token, is not a proxy (the EIP-1967 slots are empty) and is not upgradeable. Nothing called this address in the 90 days before the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 38 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for owners with code: permit has none (lines 36-57), and neither ERC-1271 selector is in the runtime code.
- Ruled out: another signed function: the source's only recovery outside the ECDSA library is ECDSA.recover inside permit (line 53); the imported OpenZeppelin draft-ERC20Permit is not inherited.
- Ruled out: a fixed gas amount on the recovery: permit calls ECDSA.recover in Solidity, which forwards all gas, and the study's scan found no constant-gas recovery.
- Ruled out: permit closed by the token's expiry: permit checks only the caller's deadline (line 45), not the token's expiry, so it still sets allowances at the block.
- Ruled out: an uninitialized implementation never used alone: initialize ran (YT is set at 0xbf3adc8976917574dd8fc3363884167f58f9ad79), the code at this address is 8,032 bytes, and the EIP-1967 implementation and beacon slots are empty.
- Ruled out: a transaction replay: the study's tables hold no replay for this code family, and no transaction of this address is on record.
- Ruled out: a token whose whole supply sits at the zero address (a pair whose liquidity left): totalSupply() is positive and balanceOf(the zero address) is zero, so a real holder holds the remainder.
- Ruled out: other copies: 37 other addresses run the same code; each is its own principal token for its own market, so this card is about this address only.
- Ruled out: the row's explorer label names another market (PT-Silo crvUSD-28MAR2024): this token's own name at the block is PT vETH-WETH_BalancerLP Aura 26SEP2024.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
