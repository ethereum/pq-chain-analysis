---
id: contract-f15cd177-signed-shortcut-lost
format: 2
title: Verse Exchange providers lose permit when their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A provider loses permit only by moving its account to real code; approve sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf15cd1772bd3825fcc7cc52056fe9e3a3660c240'
  code: bytecode
  code_url: https://etherscan.io/address/0xf15cd1772bd3825fcc7cc52056fe9e3a3660c240#code
  proxy_of: '0x7f3e570513bd24e0177c126bc226088a057a08ec'
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell the pair's liquidity providers whose accounts will take real code to set allowances with approve; permit
  stops working for them.
evidence_level: bytecode
checks:
- id: clone-code
  code: '0xf15cd1772bd3825fcc7cc52056fe9e3a3660c240'
  is: contract
  bytes: 45
  says: the address holds the 45-byte runtime code of an EIP-1167 clone
  for:
  - notes
- id: clone-target
  bytecode: '0xf15cd1772bd3825fcc7cc52056fe9e3a3660c240'
  has: '0x737f3e570513bd24e0177c126bc226088a057a08ec5af4'
  says: the clone's code fixes its delegation to the pair code at 0x7f3e570513bd24e0177c126bc226088a057a08ec
  for:
  - notes
- id: impl-code
  code: '0x7f3e570513bd24e0177c126bc226088a057a08ec'
  is: contract
  bytes: 8201
  says: the pair code the clone runs is 8,201 bytes of unverified runtime code
  for:
  - evidence-1
- id: permit-typehash
  bytecode: '0x7f3e570513bd24e0177c126bc226088a057a08ec'
  has: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the standard EIP-2612 permit typehash is baked into the pair code
  for:
  - what
- id: permit-domain
  call: '0xf15cd1772bd3825fcc7cc52056fe9e3a3660c240'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0xe9e4e0cb27b5a40914559a10fd3861b728cbc90bfd18e70c5a04fa9b37042065'
  says: the token's own view returns that constant as the permit digest's domain separator
  for:
  - notes
- id: permit-domain-const
  bytecode: '0x7f3e570513bd24e0177c126bc226088a057a08ec'
  has: '0xe9e4e0cb27b5a40914559a10fd3861b728cbc90bfd18e70c5a04fa9b37042065'
  says: that domain separator is a constant baked into the pair code
  for:
  - notes
- id: permit-recover
  bytecode: '0x7f3e570513bd24e0177c126bc226088a057a08ec'
  has: '0x60019060a0016020604051602081039080840390855afa'
  says: permit's signature check calls the ecrecover precompile, forwarding all remaining gas
  for:
  - evidence-1
  - what
- id: permit-compare
  bytecode: '0x7f3e570513bd24e0177c126bc226088a057a08ec'
  has: '0x6001600160a01b038116158015906113825750886001600160a01b0316816001600160a01b031614'
  says: the recovered address must be non-zero and equal the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-invalid-sig
  call: '0xf15cd1772bd3825fcc7cc52056fe9e3a3660c240'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 99999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'SwapsERC20: INVALID_SIGNATURE'
  says: a permit with an empty signature reverts on that check through the clone
  for:
  - what
- id: permit-expired
  call: '0xf15cd1772bd3825fcc7cc52056fe9e3a3660c240'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 0
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: PERMIT_CALL_EXPIRED
  says: the permit selector routes through the clone and its deadline check runs
  for:
  - notes
- id: approve-direct
  bytecode: '0x7f3e570513bd24e0177c126bc226088a057a08ec'
  has: '0x5b600061090333848461184856'
  says: approve writes the allowance for the caller, with no signature, through the same allowance writer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-works
  call: '0xf15cd1772bd3825fcc7cc52056fe9e3a3660c240'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  is: true
  says: a dry approve call at the block returns true, so the direct path is open
  for:
  - action
  - evidence-2
- id: no-1271-final
  selector: '0x7f3e570513bd24e0177c126bc226088a057a08ec'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer with code through the final ERC-1271 interface
  for:
  - action
  - justification
- id: no-1271-legacy
  selector: '0x7f3e570513bd24e0177c126bc226088a057a08ec'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a signer with code through the legacy ERC-1271 interface
  for:
  - notes
- id: no-1271-0b135d3f
  bytecode: '0x7f3e570513bd24e0177c126bc226088a057a08ec'
  has: '0x0b135d3f'
  absent: true
  says: the third signature-validation selector is absent from the code
  for:
  - notes
- id: no-1271-shifted
  bytecode: '0x7f3e570513bd24e0177c126bc226088a057a08ec'
  has: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  absent: true
  says: the final ERC-1271 selector is absent as a shifted 32-byte word too
  for:
  - notes
- id: no-1271-shifted-legacy
  bytecode: '0x7f3e570513bd24e0177c126bc226088a057a08ec'
  has: '0x20c13b0b00000000000000000000000000000000000000000000000000000000'
  absent: true
  says: the legacy ERC-1271 selector is absent as a shifted 32-byte word too
  for:
  - notes
- id: no-1271-shifted-0b135d3f
  bytecode: '0x7f3e570513bd24e0177c126bc226088a057a08ec'
  has: '0x0b135d3f00000000000000000000000000000000000000000000000000000000'
  absent: true
  says: the third signature-validation selector is absent as a shifted 32-byte word too
  for:
  - notes
- id: reserves
  call: '0xf15cd1772bd3825fcc7cc52056fe9e3a3660c240'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '18141880965767084'
  - '10748150038910'
  - '1794866855'
  says: the pair's own reserves, last updated at timestamp 1794866855 (2026-11-16), read through the clone
  for:
  - what
  - whose
- id: supply
  call: '0xf15cd1772bd3825fcc7cc52056fe9e3a3660c240'
  fn: totalSupply()(uint256)
  is: '441268644030187'
  says: about 0.000441 LP tokens exist, so liquidity providers hold this pair
  for:
  - what
  - whose
- id: supply-slot
  storage: '0xf15cd1772bd3825fcc7cc52056fe9e3a3660c240'
  slot: '0x00'
  is: 441268644030187
  says: the LP supply sits in the clone's own storage
  for:
  - notes
- id: token0
  call: '0xf15cd1772bd3825fcc7cc52056fe9e3a3660c240'
  fn: token0()(address)
  is: '0x6B175474E89094C44Da98b954EedeAC495271d0F'
  says: the first token of the pair is DAI
  for:
  - what
- id: token1
  call: '0xf15cd1772bd3825fcc7cc52056fe9e3a3660c240'
  fn: token1()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the second token of the pair is WETH
  for:
  - what
- id: dai-balance
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf15cd1772bd3825fcc7cc52056fe9e3a3660c240'
  is: '18141880965767084'
  says: the pair holds 18,141,880,965,767,084 wei of DAI
  for:
  - what
- id: weth-balance
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf15cd1772bd3825fcc7cc52056fe9e3a3660c240'
  is: '10748150038910'
  says: the pair holds 10,748,150,038,910 wei of WETH
  for:
  - what
- id: dai-decimals
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: decimals()(uint8)
  is: 18
  says: DAI has 18 decimals, so the balance reads as about 0.018 DAI
  for:
  - what
- id: weth-decimals
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: decimals()(uint8)
  is: 18
  says: WETH has 18 decimals, so the balance reads as about 0.000011 WETH
  for:
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf15cd1772bd3825fcc7cc52056fe9e3a3660c240'
  is: '0'
  says: the pair holds no ether
  for:
  - notes
- id: name
  call: '0xf15cd1772bd3825fcc7cc52056fe9e3a3660c240'
  fn: name()(string)
  is: Verse Exchange
  says: the pair token's own name, read from the chain
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f15cd177, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Verse Exchange pair: a 45-byte EIP-1167 clone delegating to the 8,201-byte unverified pair code 0x7f3e570513bd24e0177c126bc226088a057a08ec
    (its own row was removed earlier as uninitialized; the clone holds the state — about 0.018 DAI and 0.000011
    WETH of reserves behind 0.000441 LP tokens, whose users). The pair''s permit (runtime bytecode, single ecrecover
    precompile call, recovered address masked and compared with the provider named in the call) beside the direct
    approve; no ERC-1271 selector is in the code. Dry calls at the block: a self-signed valid permit succeeds, one
    with a foreign signer must equal the provider, approve returns true, so the signed path is live. A provider
    whose account takes real code loses only permit; an EIP-7702 delegation keeps working. A migration notice: PQ-19,
    INFORMATIONAL, liveness, bytecode evidence (candidate). Two questions stay open on the card (the LP holder list
    and the 90-day call count need event logs); they back no displayed claim. Refuter agreed after re-reading the
    bytecode and signing its own valid permit; no corrections.'
- who: "reader-81"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every displayed claim holds: the 45-byte clone delegates to the 8,201-byte unverified pair code whose single ecrecover call is masked and compared with the calldata owner, no ERC-1271 selector is present, the direct approve writes the same allowance slot, and the dry calls (including a self-signed valid permit) prove the signed path is live at the block."
  claims: "6109fe249767466966a3d5f15def29d709e0552b677c2bb128012a89fb3890d0"
related: []
---

## What happens

The Verse Exchange pair sets allowances by ECDSA permit and by approve. The signer permit recovers must equal the provider named in the call; providers whose accounts take real code lose it (an EIP-7702 delegation keeps working). It holds about 0.018 DAI and 0.000011 WETH behind 0.000441 LP tokens.

## Evidence

- The [pair code](https://etherscan.io/address/0x7f3e570513bd24e0177c126bc226088a057a08ec#code) recovers the permit signer with ecrecover and requires it to equal the provider named in the call.
- [approve](https://etherscan.io/address/0xf15cd1772bd3825fcc7cc52056fe9e3a3660c240#code) on the pair token sets the caller's allowance with no signature; a dry call at the block returns true.

## Reviewer notes

### Mechanism

The address is a 45-byte EIP-1167 clone whose code fixes its delegation to the pair code at 0x7f3e570513bd24e0177c126bc226088a057a08ec (8,201 unverified bytes). Every call delegates, so the pair state read here - reserves, LP supply, allowances, nonces - is the clone's own storage. permit(owner, spender, value, deadline, v, r, s) checks the deadline (revert 'PERMIT_CALL_EXPIRED'), bumps nonces[owner] (slot 3), builds the EIP-712 digest keccak(0x1901 || DOMAIN_SEPARATOR || keccak(abi.encode(PERMIT_TYPEHASH, owner, spender, value, nonce, deadline))) with the standard permit typehash and a domain separator that is a constant in the code (the token's own DOMAIN_SEPARATOR() returns the same constant), and calls the ecrecover precompile with the GAS opcode, all remaining gas. It then requires the recovered address to be non-zero and to equal the owner named in the call (revert 'SwapsERC20: INVALID_SIGNATURE') and writes allowance[owner][spender] = value in the slot-2 mapping - the same writer approve reaches with the caller as owner, so the direct path sets the same storage. No other function recovers a signature: the three signature-validation selectors are absent, plain and shifted, and the single extcodesize guard sits in the token-transfer helper. Under EIP-8151 the recovery returns nothing when the recovered account holds real code, so the require fails and permit reverts; the gas is forwarded, so nothing fails before anyone migrates.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for a signer with code: the runtime code has none of the signature-validation selectors (1626ba7e, 20c13b0b, 0b135d3f), plain or as a shifted 32-byte word, and the single extcodesize guard is in the token-transfer helper, not on the signature path.
- Ruled out: A fixed-gas recovery: permit calls the precompile with the GAS opcode, all remaining gas, and dry calls at the block ran through to the deadline and signature checks, so nothing fails before anyone migrates.
- Ruled out: A second copy on this address: the pair code at 0x7f3e570513bd24e0177c126bc226088a057a08ec runs only behind this clone here; this card reads the clone's own state through it (the reserves, supply, allowance and nonce slots are the clone's).

### Questions

- Which addresses hold the 0.000441 LP tokens: the holder list needs the pair's event logs, which this card does not read.
- How many transactions called the pair in the 90 days before the block: the row carries no use table.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
