---
id: contract-aaf376a0-signer-upgrade-only
format: 2
title: RFQ swap stops filling quotes if its owner's key account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, takers lose the quote and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaaf376a0bc08443d1f2a28c1d4783c1da403deeb'
  code: bytecode
  code_url: https://etherscan.io/address/0xaaf376a0bc08443d1f2a28c1d4783c1da403deeb#code
  proxy_of: '0xa920dcb498cdd8b7d6d68a1da5e96b5b0bac3de3'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb8e9dd3d507e048966e3815610a6fd8ce8a0f14b'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Upgrade to code that trusts a new quote-signing key before moving the owner's signing account to real code.
evidence_level: bytecode
checks:
- id: domain
  call: '0xaaf376a0bc08443d1f2a28c1d4783c1da403deeb'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - Sandwich RFQ
  - '1'
  - 1
  - '0xaaf376a0bc08443d1f2a28c1d4783c1da403deeb'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the contract signs quotes under the EIP-712 domain Sandwich RFQ, version 1, at this address
  for:
  - what
- id: const
  bytecode: '0xa920dcb498cdd8b7d6d68a1da5e96b5b0bac3de3'
  has: 73651ed4cc2557d2956f1e98e2dbe57c755403ce26
  says: the implementation pushes the signer address 0x651ed4cc… as a constant in its code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  call: '0xaaf376a0bc08443d1f2a28c1d4783c1da403deeb'
  data: '0x1d4e8900'
  is: '0x000000000000000000000000651ed4cc2557d2956f1e98e2dbe57c755403ce26'
  says: the signer getter returns the constant key 0x651ed4cc…
  for:
  - action
  - what
- id: owner
  call: '0xaaf376a0bc08443d1f2a28c1d4783c1da403deeb'
  fn: owner()(address)
  is: '0x651ed4cc2557d2956f1e98e2dbe57c755403ce26'
  says: the contract's owner is the same account as the quote signer
  for:
  - action
  - justification
  - what
  - whose
- id: eoa
  code: '0x651ed4cc2557d2956f1e98e2dbe57c755403ce26'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: live
  nonce: '0x651ed4cc2557d2956f1e98e2dbe57c755403ce26'
  min: 900
  says: the signer account has sent over 900 transactions, so its key is live
  for:
  - notes
- id: maker
  call: '0xaaf376a0bc08443d1f2a28c1d4783c1da403deeb'
  from: '0x1111111111111111111111111111111111111111'
  data: '0x56a52e7c00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000022222222222222222222222222222222222222220000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000303900000000000000000000000000000000000000000000000000000000000000034554480000000000000000000000000000000000000000000000000000000000'
  reverts_with: maker!=signer
  says: a quote whose maker is not the constant key is refused
  for:
  - evidence-1
  - what
- id: badsig
  call: '0xaaf376a0bc08443d1f2a28c1d4783c1da403deeb'
  from: '0x1111111111111111111111111111111111111111'
  data: '0x56a52e7c00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000651ed4cc2557d2956f1e98e2dbe57c755403ce260000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000303900000000000000000000000000000000000000000000000000000000000000034554480000000000000000000000000000000000000000000000000000000000'
  reverts_with: bad sig
  says: a quote with the right maker but a signature the constant key did not make is refused at the signature check
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0xa920dcb498cdd8b7d6d68a1da5e96b5b0bac3de3'
  has: 60015afa
  says: the implementation calls the ecrecover precompile with all remaining gas
  for:
  - what
- id: no1271
  selector: '0xa920dcb498cdd8b7d6d68a1da5e96b5b0bac3de3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer with code through ERC-1271
  for:
  - what
- id: adminslot
  storage: '0xaaf376a0bc08443d1f2a28c1d4783c1da403deeb'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000b8e9dd3d507e048966e3815610a6fd8ce8a0f14b'
  says: the proxy's EIP-1967 admin is the contract 0xb8e9dd3d…
  for:
  - evidence-2
- id: padmin
  call: '0xb8e9dd3d507e048966e3815610a6fd8ce8a0f14b'
  fn: owner()(address)
  is: '0x651ed4cc2557d2956f1e98e2dbe57c755403ce26'
  says: the proxy admin is owned by the same account as the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade
  call: '0xb8e9dd3d507e048966e3815610a6fd8ce8a0f14b'
  from: '0x1111111111111111111111111111111111111111'
  fn: upgradeAndCall(address,address,bytes)()
  args:
  - '0xaaf376a0bc08443d1f2a28c1d4783c1da403deeb'
  - '0x1111111111111111111111111111111111111111'
  - 0x
  reverts_with: '0x118cdaa70000000000000000000000001111111111111111111111111111111111111111'
  says: the proxy admin's upgradeAndCall is restricted to its owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  call: '0xaaf376a0bc08443d1f2a28c1d4783c1da403deeb'
  from: '0x1111111111111111111111111111111111111111'
  fn: withdrawInventory(bytes32,address,uint256)()
  args:
  - '0xaaaebeba3810b1e6b70781f14b2d72c1cb89c0b2b320c43bb67ff79f562f5ff4'
  - '0x1111111111111111111111111111111111111111'
  - '1'
  reverts_with: '0x118cdaa70000000000000000000000001111111111111111111111111111111111111111'
  says: only the owner can withdraw the inventory, which is the operator's
  for:
  - whose
- id: pair
  call: '0xaaf376a0bc08443d1f2a28c1d4783c1da403deeb'
  fn: tokenConfigs(bytes32)(address,address,uint8,uint8,bool,uint256)
  args:
  - '0xaaaebeba3810b1e6b70781f14b2d72c1cb89c0b2b320c43bb67ff79f562f5ff4'
  is:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - 6
  - 18
  - true
  - 261692614798503461
  says: the pair under the symbol key ETH is USDC/WETH and enabled
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaaf376a0bc08443d1f2a28c1d4783c1da403deeb'
  is: 0
  says: the contract holds no USDC
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaaf376a0bc08443d1f2a28c1d4783c1da403deeb'
  is: 0
  says: the contract holds no WETH
  for:
  - what
- id: balrev
  bytecode: '0xa920dcb498cdd8b7d6d68a1da5e96b5b0bac3de3'
  has: 6662616c616e6365
  says: the fill reverts with "balance" when the contract's own balance of the token paid out is too low
  for:
  - what
- id: "who-sends"
  tx: "0x5467f0cbe05a8cd8febcef322a36ee03de1aea26c72e36483837bde010022228"
  to: "0xaaf376a0bc08443d1f2a28c1d4783c1da403deeb"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-aaf376a0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified Sandwich RFQ proxy: fills require the quote''s maker and the recovered signer (all gas)
    to equal one fixed key 0x651ed4cc..., also the owner and the owner of the upgrade admin (no code, 902 txs);
    no ERC-1271. Only an upgrade replaces the key: moved from fixed-signer to signer-upgrade-only, PQ-17, re-rated
    MEDIUM to INFORMATIONAL. The enabled pair holds no inventory. Refuter agreed; no correction by the reader. Candidate
    (bytecode evidence).'
- who: "reader-22"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified Sandwich RFQ proxy: fills require the quote's maker and the recovered signer (all gas) to equal one fixed key 0x651ed4cc..., also the owner and the owner of the upgrade admin (no code, 9..."
  claims: "733c9790ebc90fa69faa321a27baf0b73a514d606551566c67c69814aac8ec4c"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: INFORMATIONAL holds: only quotes stop; it holds no USDC or WETH, and the owner withdraws inventory directly; signer is a code constant, only an upgrade replaces it, so third-party holds."
  claims: "7156775d9dc0c7645711d1dbdd0c228b9e9e2c6b5f48e34d88786f4a57a10481"
related: []
---

## What happens

This Sandwich RFQ swap fills a quote only if its owner's key, fixed in its code, signed it. If that account takes real code, every quote fails until an upgrade sets a new key. Takers cannot make it vouch; an EIP-7702 delegation keeps working. It holds no USDC or WETH to pay quotes out at the block.

## Evidence

- The [implementation's bytecode](https://etherscan.io/address/0xa920dcb498cdd8b7d6d68a1da5e96b5b0bac3de3#code) holds the signer as a constant and rejects quotes with "maker!=signer" or "bad sig" unless it signed them.
- The [proxy's admin contract](https://etherscan.io/address/0xb8e9dd3d507e048966e3815610a6fd8ce8a0f14b#code) belongs to the same account, which alone can upgrade the code.

## Reviewer notes

### Mechanism

Selector 0x56a52e7c (fill) takes a quote (maker, taker, symbol, side, price, notional, expiry, nonce) and v, r, s. It requires taker == msg.sender ("caller!=taker"), taker != 0, maker == the PUSH20 constant 0x651ed4cc… ("maker!=signer"), expiry not passed, price and notional non-zero, quote not used; then hashes the EIP-712 struct under the domain "Sandwich RFQ" version 1, recovers it with OpenZeppelin tryRecover (STATICCALL to precompile 1 with all remaining gas) and compares the result with the same constant ("bad sig"). It then checks a stored inventory and balanceOf(this) for the token paid out, pulls the taker's token with transferFrom and pays out with transfer. Getter 0x1d4e8900 returns the constant. owner() of the proxy and owner() of its OpenZeppelin 5.0.0 ProxyAdmin are the same EOA (nonce 902), so the key holder is the operator. Every other state-changing function (setTokenEnabled, 0x27c54111, 0xe54c80b1, withdrawInventory, sweepToken, ownership) is onlyOwner. The only known pair, symbol key ETH, is USDC/WETH and enabled; the proxy holds no USDC, WETH or ETH at the block. Under EIP-8151, once the owner's account has real code, ecrecover returns nothing and every fill reverts with "bad sig"; the owner still controls the ProxyAdmin by msg.sender and can upgrade to code with a new key. Amended text: takers need the key's signature and lose the quote when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the implementation.
- Ruled out: a fixed gas amount: the recovery STATICCALL forwards all remaining gas (PUSH1 1, GAS, STATICCALL).
- Ruled out: a fill without the signature: every other state-changing function reverts for a non-owner with OwnableUnauthorizedAccount, and the fill reverts with "bad sig" for an unsigned quote.
- Ruled out: an unused address: the proxy is initialized, its owner is set and a USDC/WETH pair is enabled; whether anyone filled quotes recently is not established (no log scan), and its 90-day count is 0.
- Ruled out: a key that is already a contract: the signer account has no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
