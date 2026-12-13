---
id: contract-2da512ea-signer-key
format: 2
title: Market-maker Safe's fallback handler trusts one forgeable ECDSA key
status: candidate
severity: MEDIUM
justification: The handler's own code has no ERC-1271 fallback; MEDIUM, only a new handler deployment fixes it.
category: quantum-exposure
pattern: PQ-4
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2da512ea8cff88c046d1b402251ff37398752458'
  code: decompiled
  code_url: code/0xec5b97cf6af5d05d9ea0f9a5778479c94685b4e015e091420e2300d22c1e7efb.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 43476
impact: funds-loss
action: Deploy a fallback handler with post-quantum verification and point the Safe at it with setFallbackHandler.
evidence_level: bytecode
checks:
- id: hrec
  bytecode: '0x2da512ea8cff88c046d1b402251ff37398752458'
  has: 604051602081039080840390855afa
  says: the handler calls the ecrecover precompile with the standard Solidity inline-assembly pattern
  for:
  - evidence-1
  - what
- id: hmap
  bytecode: '0x2da512ea8cff88c046d1b402251ff37398752458'
  has: 5b5f5f610121838561025c90919063ffffffff16565b90505f5f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff161561018157631626ba7e60e01b
  says: the recovered address is looked up in mapping slot 0, returning the ERC-1271 magic value only when the flag
    is set
  for:
  - evidence-1
  - justification
  - what
- id: hsetter
  bytecode: '0x2da512ea8cff88c046d1b402251ff37398752458'
  has: 7f00000000000000000000000011f0d0818aa278cce4b1c42240772ee48f4260cd73ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161461031457
  says: setSigner checks the caller against the fixed constant 0x11f0d0818aa278cce4b1c42240772ee48f4260cd
  for:
  - evidence-3
- id: authsig
  call: '0x2da512ea8cff88c046d1b402251ff37398752458'
  data: '0x5d2b6a4e00000000000000000000000095649074e8e7820d106ed359904996fde898410b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: authorizedSigners(0x95649074…) is true
  for:
  - what
- id: safe-handler
  storage: '0xb7131fc8cdc43060a6210257f537dba5fcae6aed'
  slot: '0x6c9a6c4a39284e37ed1cf53d337577d14212a4870fb976a4366c693b939918d5'
  is: '0x0000000000000000000000002da512ea8cff88c046d1b402251ff37398752458'
  says: the maker Safe's fallback handler slot holds this address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-owners
  call: '0x11f0d0818aa278cce4b1c42240772ee48f4260cd'
  fn: getOwners()(address[])
  is:
  - '0x5d1bb9fc307ed198c7bce78da22b998bd53e5d14'
  - '0x6f8d3549eaa993755a99536566a4849b78517969'
  - '0x6e64095a0170b8c1721694b49fb58c974a4c45f0'
  says: the setSigner caller is a Safe with 3 owners
  for:
  - action
  - evidence-3
- id: admin-thr
  call: '0x11f0d0818aa278cce4b1c42240772ee48f4260cd'
  fn: getThreshold()(uint256)
  is: 2
  says: that Safe's threshold is 2 of 3
  for:
  - action
  - evidence-3
- id: safe-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb7131fc8cdc43060a6210257f537dba5fcae6aed'
  is: 106794363440526817854
  says: the maker Safe holds about 106.8 WETH
  for:
  - whose
- id: safe-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb7131fc8cdc43060a6210257f537dba5fcae6aed'
  is: 1797016916
  says: the maker Safe holds about 1,797 USDC
  for:
  - whose
- id: safe-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb7131fc8cdc43060a6210257f537dba5fcae6aed'
  is: 11255926803
  says: the maker Safe holds about 11,256 USDT
  for:
  - notes
- id: h-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2da512ea8cff88c046d1b402251ff37398752458'
  is: 0
  says: the handler holds 0 WETH at the block
  for:
  - what
- id: h-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2da512ea8cff88c046d1b402251ff37398752458'
  is: 0
  says: the handler holds 0 USDC at the block
  for:
  - what
- id: h-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2da512ea8cff88c046d1b402251ff37398752458'
  is: 0
  says: the handler holds 0 USDT at the block
  for:
  - what
- id: p2-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: allowance(address,address)(uint256)
  args:
  - '0xb7131fc8cdc43060a6210257f537dba5fcae6aed'
  - '0x000000000022d473030f116ddee9f6b43ac78ba3'
  is: 115792089237316195423570985008687907853269984665640564039457584007913129639935
  says: Permit2 may spend all the Safe's WETH
  for:
  - evidence-2
  - what
- id: p2-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: allowance(address,address)(uint256)
  args:
  - '0xb7131fc8cdc43060a6210257f537dba5fcae6aed'
  - '0x000000000022d473030f116ddee9f6b43ac78ba3'
  is: 115792089237316195423570985008687907853269984665640564039457583989400941327960
  says: Permit2 may spend all the Safe's USDC
  for:
  - evidence-2
  - what
- id: tx1
  tx: '0xb733e1c973cfc03d50dda15484d718e2b6a4110815b59e7530623deea055a2d5'
  to: '0x9008d19f58aabd9ed0d60971565aa8510560ab41'
  ok: true
  says: a real transaction trading the Safe's own inventory succeeded
  for:
  - whose
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: review (Review22)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: r-bee3211a, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'kept: Quantum exposure (PQ-4): a Safe''s fallback handler checks orders with ECDSA against a signer mapping,
    with no ERC-1271 branch; setSigner (gated to a 2-of-3 Safe) only swaps EOAs, so the fix is a new handler: MEDIUM
    kept. Open on the card: other signers than 0x95649074 (SignerUpdated logs). Refuter agreed.'
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Handler ecrecovers and checks authorizedSigners (0x95649074 true at block), no ERC-1271 branch, setSigner 'Only owner' = 2-of-3 Safe; Safe's handler slot and Permit2 allowances match."
  claims: "a2c851d418d8ab39ae630c11f8e908e605c14bc6236f923fc069ebb0d5be9339"
related: []
---

## What happens

The handler holds no WETH, USDC or USDT (ETH and other tokens not read); the Safe it serves lets Permit2 spend unlimited WETH and USDC. It checks an ECDSA signer against a mapping, with no ERC-1271 fallback. A forged key could sign Permit2 pulls of the Safe's tokens.

## Evidence

- The [contract](https://etherscan.io/address/0x2da512ea8cff88c046d1b402251ff37398752458#code) recovers the signer with ECDSA, looks it up in a mapping, and returns the ERC-1271 magic value only when it is marked authorised.
- The [Safe](https://etherscan.io/address/0xb7131fc8cdc43060a6210257f537dba5fcae6aed) stores this contract as its fallback handler and lets Permit2 spend all of its WETH and USDC.
- setSigner is gated to a [2-of-3 Safe](https://etherscan.io/address/0x11f0d0818aa278cce4b1c42240772ee48f4260cd), not a single EOA.

## Reviewer notes

### Mechanism

Unverified, non-proxy contract (2,747 bytes). The maker Safe 0xb7131fc8… (Safe 1.4.1) stores this address as its fallback handler (slot keccak256('fallback_manager.handler.address')-1), so unrecognised calls on the Safe, including isValidSignature(bytes32,bytes), are forwarded here. The handler's 0x1626ba7e function recovers the signer with the standard ecrecover assembly, then looks the recovered address up in a mapping at slot 0 (authorizedSigners); if the flag is set it returns the ERC-1271 magic value, otherwise 0xffffffff. There is no ERC-1271 branch and no code-length check, so a signer whose account later takes real code can never match through this path either. 0x95649074e8e7820d106ed359904996fde898410b is marked authorised and is the address a real Safe fill recovered in the dossier's trace. setSigner(address,bool) checks CALLER against the fixed constant 0x11f0d0818aa278cce4b1c42240772ee48f4260cd, which is itself a Gnosis Safe proxy with 3 owners and a 2-of-3 threshold, not an EOA. The maker Safe gives Permit2 unlimited allowance on WETH and USDC; a forged authorised key can sign a Permit2 permitTransferFrom that pulls them.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-length branch for an authorised signer with code: the 0x1626ba7e function holds only the ecrecover call and the mapping read, nothing else.
- Ruled out: a single-EOA owner: setSigner's CALLER check targets 0x11f0d0818aa278cce4b1c42240772ee48f4260cd, which has its own code and a 2-of-3 owner Safe behind it, confirmed live (one owner's nonce is 112).
- Ruled out: the contract being a proxy: the EIP-1967 implementation and admin slots are not set (tool facts, upgradeable: no).

### Questions

- Which other addresses do the handler's SignerUpdated(address,bool) events mark true, and are any still authorised besides 0x95649074…? Only that one address was confirmed by a direct call.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
