---
id: contract-59f767ec-signer-upgrade-only
format: 2
title: "If reopened, claims at Ankr's DOT pool fail once its signer takes real code"
status: confirmed
severity: INFORMATIONAL
justification: Claims are closed and only the team's Safe can reopen them; holders of bonds need no signature to hand them in.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-29
block: 26739200
contract:
  address: '0x59f767ec659e9fe01ebcf930465e2ad4cc0f208e'
  project: ankr
  label: 'Ankr: DOT pool'
  code: bytecode
  code_url: https://etherscan.io/address/0x59f767ec659e9fe01ebcf930465e2ad4cc0f208e#code
  proxy_of: '0x526ca4fc03c5690ce76e49f7cf3cec5fd9338834'
  copies: 1
  upgradeable: 'yes'
  admin: '0x06bc821b2c200968512a4bb4a1636e768088b13c'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the claims closed. Before an upgrade reopens them, replace the stored signer, or claims stop once it takes real code.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0x59f767ec659e9fe01ebcf930465e2ad4cc0f208e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000526ca4fc03c5690ce76e49f7cf3cec5fd9338834'
  says: the EIP-1967 implementation slot holds 0x526ca4fc
  for:
  - what
  - evidence-1
  - notes
- id: admin-slot
  storage: '0x59f767ec659e9fe01ebcf930465e2ad4cc0f208e'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000006bc821b2c200968512a4bb4a1636e768088b13c'
  says: the EIP-1967 admin slot holds ProxyAdmin 0x06bc821b
  for:
  - action
  - evidence-2
  - justification
  - notes
- id: admin-owner
  call: '0x06bc821b2c200968512a4bb4a1636e768088b13c'
  fn: owner()(address)
  is: '0xa3464e1b86ee6941a600f9f69c61a47322af918f'
  says: the ProxyAdmin owner is 0xA3464e1b
  for:
  - action
  - evidence-2
  - justification
  - notes
- id: safe-threshold
  call: '0xa3464e1b86ee6941a600f9f69c61a47322af918f'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner Safe requires 3 signatures
  for:
  - action
  - evidence-2
  - justification
  - notes
- id: safe-nonce
  call: '0xa3464e1b86ee6941a600f9f69c61a47322af918f'
  fn: nonce()(uint256)
  is: 87
  says: the owner Safe has executed 87 transactions
  for:
  - action
- id: upgrade-sel
  selector: '0x06bc821b2c200968512a4bb4a1636e768088b13c'
  fn: upgrade(address,address)
  says: ProxyAdmin carries upgrade(address,address) 0x99a88ec4
  for:
  - action
  - evidence-2
  - justification
  - notes
- id: signer-slot
  storage: '0x59f767ec659e9fe01ebcf930465e2ad4cc0f208e'
  slot: '0xfc'
  is: '0x000000000000000000000000098c562c57330edef0b4b906da54951569c181dc'
  says: slot 252 still holds the signer 0x098c562c
  for:
  - action
  - notes
- id: signer-code
  code: '0x098c562c57330edef0b4b906da54951569c181dc'
  is: empty
  says: the consensus signer account has no code at the block
  for:
  - action
  - notes
- id: signer-nonce
  nonce: '0x098c562c57330edef0b4b906da54951569c181dc'
  is: 4
  says: the consensus signer has sent 4 transactions
  for:
  - notes
- id: claimbonds-sel
  selector: '0x526ca4fc03c5690ce76e49f7cf3cec5fd9338834'
  fn: claimBonds(address,uint256,uint256,uint256,address,bytes)
  says: the implementation still carries claimBonds
  for:
  - what
  - evidence-1
  - notes
- id: claimfutures-sel
  selector: '0x526ca4fc03c5690ce76e49f7cf3cec5fd9338834'
  fn: claimFutures(address,uint256,uint256,uint256,address,bytes)
  says: and claimFutures
  for:
  - what
  - evidence-1
  - notes
- id: ecrecover
  bytecode: '0x526ca4fc03c5690ce76e49f7cf3cec5fd9338834'
  has: 60019060a0016020604051602081039080840390855afa15
  says: the code still holds one ecrecover, in the view isClaimValid
  for:
  - notes
- id: init-locked
  call: '0x59f767ec659e9fe01ebcf930465e2ad4cc0f208e'
  fn: initialize(address,address,address,address)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0x00000000000000000000000000000000000000bb'
  - '0x00000000000000000000000000000000000000cc'
  - '0x00000000000000000000000000000000000000dd'
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize is locked at the block
  for:
  - notes
- id: paused
  call: '0x59f767ec659e9fe01ebcf930465e2ad4cc0f208e'
  fn: paused()(bool)
  is: false
  says: the pool is not paused at the block
  for:
  - notes
- id: valid-probe
  call: '0x59f767ec659e9fe01ebcf930465e2ad4cc0f208e'
  fn: isClaimValid(address,uint256,uint256,uint256,address,bytes)(bool)
  args:
  - '0x5cc56c266143f29a5054b9ae07f3ac3513a7965e'
  - 123456789
  - 99999999
  - 1
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x980b47611d48d36b416e995b9574d0e0256835e9fdaf3833c86d93aaf830cefb0c22968807cb1e55a3fd5312b508ca46c08a31593b29fec2d15b4b9254b055521c'
  from: '0x00000000000000000000000000000000000000aa'
  override:
    '0x59f767ec659e9fe01ebcf930465e2ad4cc0f208e':
      stateDiff:
        '0x00000000000000000000000000000000000000000000000000000000000000fc': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: true
  says: the view isClaimValid still accepts a test signer's signature when slot 252 is replaced; it changes nothing
  for:
  - notes
- id: docs
  ref: https://github.com/Ankr-network/ankr-docs/blob/764618a64d51657eaa916a56d4c096488a6fcaf6/pages/staking-extra/staking-smart-contracts.mdx
  says: Ankr's own documentation names this address its polkadotPool
  for:
  - evidence-3
  - project
- id: pool-owner
  call: '0x59f767ec659e9fe01ebcf930465e2ad4cc0f208e'
  fn: owner()(address)
  is: '0xa3464e1b86ee6941a600f9f69c61a47322af918f'
  says: the pool's owner is the Safe 0xa3464e1b
  for:
  - project
- id: ankr-owner
  call: '0xe95a203b1a91a908f9b9ce46459d101078c2c3cb'
  fn: owner()(address)
  is: '0xa3464e1b86ee6941a600f9f69c61a47322af918f'
  says: the same Safe owns the token 0xe95a203b
  for:
  - project
- id: ankr-name
  call: '0xe95a203b1a91a908f9b9ce46459d101078c2c3cb'
  fn: name()(string)
  is: Ankr Staked ETH
  says: that token is Ankr Staked ETH
  for:
  - project
- id: safe-owners
  call: '0xa3464e1b86ee6941a600f9f69c61a47322af918f'
  fn: getOwners()(address[])
  is:
  - '0xc63a2dc360707b718c534eec2f6dd09d4dd457c8'
  - '0x922a8affe0a3f6bb8940281c05fc65f4993d64dc'
  - '0x57f9672ba603251c9c03b36cabdbbca7ca8cfcf4'
  - '0x39575f3413c727970e4ed642c27e801fa807dfff'
  - '0xe088d9e0498a83f05871f8c09d6ce820586b0dd9'
  says: the Safe's five owners
  for:
  - action
  - justification
  - notes
- id: safe-owner-1
  code: '0xc63a2dc360707b718c534eec2f6dd09d4dd457c8'
  is: delegation
  says: this owner is an account with an EIP-7702 delegation, which keeps its key
  for:
  - action
  - justification
  - notes
- id: safe-owner-2
  code: '0x922a8affe0a3f6bb8940281c05fc65f4993d64dc'
  is: empty
  says: this owner is a plain account with no code
  for:
  - action
  - justification
  - notes
- id: safe-owner-3
  code: '0x57f9672ba603251c9c03b36cabdbbca7ca8cfcf4'
  is: empty
  says: this owner is a plain account with no code
  for:
  - action
  - justification
  - notes
- id: safe-owner-4
  code: '0x39575f3413c727970e4ed642c27e801fa807dfff'
  is: empty
  says: this owner is a plain account with no code
  for:
  - action
  - justification
  - notes
- id: safe-owner-5
  code: '0xe088d9e0498a83f05871f8c09d6ce820586b0dd9'
  is: empty
  says: this owner is a plain account with no code
  for:
  - action
  - justification
  - notes
- id: bonds-closed
  call: '0x59f767ec659e9fe01ebcf930465e2ad4cc0f208e'
  data: '0x1cdbbf9b0000000000000000000000005cc56c266143f29a5054b9ae07f3ac3513a7965e00000000000000000000000000000000000000000000000000000000075bcd1500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000005f5e0ff0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041980b47611d48d36b416e995b9574d0e0256835e9fdaf3833c86d93aaf830cefb0c22968807cb1e55a3fd5312b508ca46c08a31593b29fec2d15b4b9254b055521c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  override:
    '0x59f767ec659e9fe01ebcf930465e2ad4cc0f208e':
      stateDiff:
        '0x00000000000000000000000000000000000000000000000000000000000000fc': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: 'PolkadotPool: stake closed'
  says: a claim signed by a test signer put in the stored signer's place reverts with stake closed
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: futures-closed
  call: '0x59f767ec659e9fe01ebcf930465e2ad4cc0f208e'
  data: '0x4f60f52f0000000000000000000000005cc56c266143f29a5054b9ae07f3ac3513a7965e00000000000000000000000000000000000000000000000000000000075bcd1500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000005f5e0ff0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041980b47611d48d36b416e995b9574d0e0256835e9fdaf3833c86d93aaf830cefb0c22968807cb1e55a3fd5312b508ca46c08a31593b29fec2d15b4b9254b055521c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  override:
    '0x59f767ec659e9fe01ebcf930465e2ad4cc0f208e':
      stateDiff:
        '0x00000000000000000000000000000000000000000000000000000000000000fc': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: 'PolkadotPool: stake closed'
  says: so does a claim for future tokens
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: closed-text
  bytecode: '0x526ca4fc03c5690ce76e49f7cf3cec5fd9338834'
  has: 506f6c6b61646f74506f6f6c3a207374616b6520636c6f736564
  says: 'the code holds the text PolkadotPool: stake closed'
  for:
  - evidence-1
  - notes
- id: bond-exit
  call: '0x59f767ec659e9fe01ebcf930465e2ad4cc0f208e'
  data: '0x561f1e630000000000000000000000005cc56c266143f29a5054b9ae07f3ac3513a7965e000000000000000000000000000000000000000000000000000001dbe299ba9100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000020858c376a305157b6344b489f91b3dff4426f70d6d13c7f6474901a8ec56965dc'
  from: '0x3d09df73f31a44a7ac1989dc9fcab6201e14008d'
  is: 0x
  says: the largest holder can hand in all its bonds with burnBond, and no signature is asked for
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: bond-supply
  call: '0x5cc56c266143f29a5054b9ae07f3ac3513a7965e'
  fn: totalSupply()(uint256)
  is: 8517746862458
  says: 851.77 bonds are left, at 10 decimals
  for:
  - evidence-3
  - notes
- id: bond-name
  call: '0x5cc56c266143f29a5054b9ae07f3ac3513a7965e'
  fn: name()(string)
  is: Ankr Reward Earning DOT
  says: the bond is Ankr Reward Earning DOT
  for:
  - what
  - evidence-3
- id: last-claim
  tx: '0xc784b6bae7b4d70511863847b3d2ff0d61709a47517b6d8772035258a8271c17'
  to: '0x59f767ec659e9fe01ebcf930465e2ad4cc0f208e'
  ok: true
  says: the last claim that went through, on 2024-07-24, at block 20,378,395
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: r-59f767ec, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-187, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-17 INFORMATIONAL migration notice with unfixed: third-party: the Ankr DOT pool proxy''s
    claimBonds and claimFutures recover the signer with ecrecover and compare it with slot 252; initialize is locked
    and only a proxy upgrade through the ProxyAdmin (owned by a 3-of-5 Safe) can replace the signer; users submit
    the claims and cannot make the signer vouch. Candidate at bytecode evidence. Author and refuter agree; no reader
    correction. Card checked with verify_card.py.'
- who: "reader-187"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: claimBonds and claimFutures recover the signer with ecrecover and compare it with slot 252, which has no code; initialize is locked and only a proxy upgrade through the ProxyAdmin (owned by a 3-of-5 Safe) can replace the signer; users submit the claims and cannot make the signer vouch, so unfixed third-party fits; candidate at bytecode evidence; no other card covers this contract."
  claims: "10ac95388bb72f238e278cc8bceefd9b444770928c84c28f26d53f778be66a25"
- who: "skylenet:T-01a2c517-0eed-7570-be8f-9f7c6b926adc, DeepSeek"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run at block 26,739,200: both claims revert stake closed, the 3-of-5 Safe can upgrade, and holders can burn bonds without a signature."
  claims: "cd6cfd9686af87508f35a66df63424bb8c3d022e0ebc9a63ba95aaccb9747e22"
---

## What happens

Ankr's DOT pool no longer gives out bonds: since an upgrade, both claim functions always fail. Its one signer decides nothing today. If the team's Safe reopens claims by another upgrade and keeps that signer, they stop again once its account takes real code.

## Evidence

- [The implementation](https://etherscan.io/address/0x526ca4fc03c5690ce76e49f7cf3cec5fd9338834#code) reverts every claim with "stake closed", even one signed by a test key put in the stored signer's place.
- Its [proxy admin](https://etherscan.io/address/0x06bc821b2c200968512a4bb4a1636e768088b13c) is owned by a [Safe](https://etherscan.io/address/0xa3464e1b86ee6941a600f9f69c61a47322af918f) that needs 3 of 5 signatures; only its upgrade can reopen claims.
- Holders hand in their [bonds](https://etherscan.io/address/0x5cc56c266143f29a5054b9ae07f3ac3513a7965e) with burnBond, which asks for no signature: a run for the largest holder passes. 851.77 bonds are left.

## Reviewer notes

### Mechanism

Dormant. The proxy runs 0x526ca4fc03c5690ce76e49f7cf3cec5fd9338834 (not verified) since block 26,730,582. There claimBonds 0x1cdbbf9b and claimFutures 0x4f60f52f share one body: the reentrancy and pause guards, then a revert that reads no setting. Only the view isClaimValid 0x7c2f54fc reaches ecrecover. Slot 252 still holds the signer 0x098c562c; initialize, its only writer, is locked.

Reopening: ProxyAdmin 0x06bc821b, owned by the live Safe 0xa3464e1b (87 transactions), can upgrade to code that takes signed claims again. By patterns.md a path a live key can reopen by an upgrade is dormant and keeps its card (the owner, 2026-12-24, #1312).

Rated INFORMATIONAL by the census's rule for closed contracts (#6011, 2026-12-28, 09:23), whose three conditions hold:
- The code shuts the path (`bonds-closed`, `futures-closed`).
- Only the contract's own administration can lift that (`admin-owner`, `init-locked`).
- Keeping it shut strands nobody that the chain shows. The pool holds nothing. Accounts that claimed here before hold all 851.77 bonds, and burnBond takes them back without a signature.

Not visible on chain: someone who sent DOT to Ankr and never got a signed claim. No signed claim that went through was valid for more than 49 blocks, and the last one went through on 2024-07-24, so none of that kind is still open. If such a person exists, the closure keeps the bonds from him, whatever the signer does. If claims reopen with this signer, the card is HIGH again.

`unfixed: third-party`: stakers could not make the signer vouch, and no direct call replaces it (PQ-17).

### Checks

- Code read by following every branch of all 16 functions of the unverified implementation.
- With address 1 replaced so that it returns the stored signer, both claims still revert.
- All 270 successful calls of claimBonds were read for the block each claim ends at.
- skylenet's DeepSeek reader found the same code facts on its own (#6568).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-rated from INFORMATIONAL to HIGH and moved back to triage/ as a candidate, without its old reviews: users' money comes back only on the signature, and an operator's own choice to pay is no way out for them (the census's rule on #6055; #6011).
- 2026-12-28: Safe owners read (#6034).
- 2026-12-30: new implementation read at block 26,739,200: claims are closed. Rewritten as dormant, HIGH to INFORMATIONAL (#6541, #6568).
