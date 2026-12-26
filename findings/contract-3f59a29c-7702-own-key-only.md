---
id: contract-3f59a29c-7702-own-key-only
format: 2
title: Delegated account's signed transfers stop if it takes this logic as real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the delegation instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f59a29cea08b3e08e5d6eee4c2e0e55ab77a107'
  code: bytecode
  code_url: https://etherscan.io/address/0x3f59a29cea08b3e08e5d6eee4c2e0e55ab77a107#code
  copies: 6
  family: '0x92454af37a65498af30c545ee4c83df5cdad86b158ad671c0895e15c18b9c6e1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or move the account's funds out, before this account takes this logic as real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x3f59a29cea08b3e08e5d6eee4c2e0e55ab77a107'
  is: delegation
  target: '0xdbb40aa53bd5e993c072c908d073d4775e530238'
  says: the account's code is an EIP-7702 delegation to 0xdbb40aa53bd5e993c072c908d073d4775e530238
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nonce
  nonce: '0x3f59a29cea08b3e08e5d6eee4c2e0e55ab77a107'
  is: 5
  says: the account's transaction count is 5
  for:
  - evidence-2
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3f59a29cea08b3e08e5d6eee4c2e0e55ab77a107'
  is: '597748536000'
  says: the account's ETH balance is 597,748,536,000 wei
  for:
  - evidence-2
- id: recself
  bytecode: '0xdbb40aa53bd5e993c072c908d073d4775e530238'
  has: 309060019060a0016020604051602081039080840390855afa1580156107ea573d5f5f3e3d5ffd5b505050602060405103516001600160a01b03161461081b57
  says: the runtime pushes ADDRESS, calls precompile 0x01 with all gas, and jumps on the recovered address being
    equal to it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: exec
  bytecode: '0xdbb40aa53bd5e993c072c908d073d4775e530238'
  has: 5b6001600160a01b03831615806105c15750336001600160a01b03841614155b15
  says: the runtime compares an address argument with CALLER and reverts when it is zero or differs
  for:
  - what
- id: transfer
  selector: '0xdbb40aa53bd5e993c072c908d073d4775e530238'
  fn: transfer(address,uint256)
  says: the runtime holds the ERC-20 transfer selector
  for:
  - what
- id: no1271
  selector: '0xdbb40aa53bd5e993c072c908d073d4775e530238'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime does not hold the ERC-1271 selector
  for:
  - evidence-1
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
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3f59a29c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-20) candidate on bytecode: 7702 logic runs signed calls only when the signature
    recovers to the account itself, no ERC-1271; funds-locked as the account holds ETH. The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "da6895741c9b21732b9bf37429db8f4d771b411fa81cdf4359ee40c8e28451e1"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (7 ok, 2 written records); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness. Its open questions (last use, unpriced tokens) stay open; a check showing an unpriced token would make it funds-locked."
  claims: "a027aa64c6964a3d84b25700efa110bb6563a659191b329e724d907572004f99"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 6, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "094b99a79eeaea7942fb77b99197f36ba80d89265136a17c5da7d35ac4448823"
related: []
---

## What happens

This account runs unverified logic through an EIP-7702 delegation, which keeps working. The logic moves tokens or makes a call for a caller named in a signature, which must recover to the account itself. As real code it could not sign for itself, and EIP-3607 stops it sending: funds lock.

## Evidence

- The [logic's bytecode](https://etherscan.io/address/0xdbb40aa53bd5e993c072c908d073d4775e530238#code) recovers the signer with ecrecover and compares it with the account's own address; it has no ERC-1271 path.
- The [account](https://etherscan.io/address/0x3f59a29cea08b3e08e5d6eee4c2e0e55ab77a107) delegates to this logic, has a nonce of 5 and holds 0.000000598 ETH.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 5) whose code is the EIP-7702 indicator to 0xdbb40aa53bd5e993c072c908d073d4775e530238 (3,324 bytes, unverified, code hash 0x6aee7d4e...67e1, matching the dossier). The runtime has four selectors: 0x5c60da1b returns the logic's own address, 0xf912ed9c reads a nonce, and 0x914088d4 and 0xa09b6707 are the signed paths. Both first run a guard (0x0559): revert unless running at an address other than the logic itself, require a named executor argument equal to CALLER, a deadline not passed and the expected nonce. They then build an EIP-712 digest (domain with CHAINID and ADDRESS) and call the ecrecover precompile with all gas (0x07c3-0x0802), requiring the recovered address to equal ADDRESS. 0x914088d4 then sends an ERC-20 transfer (0xa9059cbb, the full balanceOf when the amount is max); 0xa09b6707 runs a call to a target other than the account or the logic. No stored key and no ERC-1271 call stand beside the self check. As a delegation the account keeps recovering under EIP-8151 and can also send its own transactions. If it took this logic as real code, its own key would recover nothing here, and EIP-3607 would stop it sending, so what it holds would be locked.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 accounts delegate to this code.
- Ruled out: erc1271: neither the ERC-1271 selector 0x1626ba7e nor the legacy 0x20c13b0b is in the logic's runtime; the recovered address is compared only with ADDRESS.
- Ruled out: another key: the logic has one SSTORE (the nonce) and no stored signer; the only signer is the account itself.
- Ruled out: unused-implementation: this address is a delegating EOA with nonce 5 and its own balance, not the logic 0xdbb40aa53bd5e993c072c908d073d4775e530238, whose guard reverts when called at its own address.
- Ruled out: breaks-by-itself: the precompile gets all gas (GAS before STATICCALL); the dossier lists no replays for this family.
- Ruled out: copies: the dossier lists no copies by address; the 6 other addresses of the family are their own rows.

### Questions

- When was the signed path last used? The dossier shows no transaction calling this account in the 90 days to the block; no check here shows the date of its last use, so the card calls it neither live nor dormant.
- Does the account hold unpriced tokens? Only the ETH balance and the priced tokens were read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 7 -> 6, every account on the delegate at block 26,438,999 (#3670).
