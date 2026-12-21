---
id: emn-c2bc2bb5-signer-upgrade-only
format: 2
title: Token rewards claims stop if the one rewards key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Claims break only if the rewards key's account takes real code; only a beacon upgrade replaces that
  key.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc2bc2bb5e29bca493a21d63e9cf66cd400961e8f'
  name: EMN
  code: bytecode
  code_url: https://etherscan.io/address/0xc2bc2bb5e29bca493a21d63e9cf66cd400961e8f#code
  proxy_of: '0xca21fdc7d2cce82bc2534e861bb26bd57463ce40'
  copies: 1
  upgradeable: 'yes'
  admin: '0xca1f5efc5fb73ce3ed7a092a2eba8738abf18852'
value:
  usd: 7
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Upgrade the beacon to code with a replaceable rewards signer before the rewards key's account takes real
  code.
evidence_level: bytecode
checks:
- id: signer-cmp
  bytecode: '0xca21fdc7d2cce82bc2534e861bb26bd57463ce40'
  has: 3373d23430aa3546c245c03ec1d3a2ab5d80cd98607e6112fd8287878787612ee9565b73ffffffffffffffffffffffffffffffffffffffff1614
  says: claimRewards puts the caller and the constant 0xd23430aa on the stack, recovers the voucher's signer and
    compares the two for equality
  for:
  - action
  - evidence-1
  - justification
  - what
- id: claim-revert
  call: '0xc2bc2bb5e29bca493a21d63e9cf66cd400961e8f'
  fn: claimRewards(uint256,uint8,bytes32,bytes32)()
  args:
  - 1
  - 27
  - '0x47fd89a9fc2d6119131d7ad57adc16d3890931e989ca9ef3d4dec3128d55726f'
  - '0x2cac51c6a1880798d7590e90c18a1544080dd42b24baf43b61a9ac18448c2ee1'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Invalid signer
  says: a valid signature by another key is refused with 'Invalid signer'
  for:
  - evidence-1
  - what
- id: pay-caller
  bytecode: '0xca21fdc7d2cce82bc2534e861bb26bd57463ce40'
  has: 61154873ffffffffffffffffffffffffffffffffffffffff831682612fc456
  says: after the claim is recorded, claimRewards sends the amount to the caller through the sendValue routine
  for:
  - what
  - whose
- id: send-all
  bytecode: '0xca21fdc7d2cce82bc2534e861bb26bd57463ce40'
  has: 5f8273ffffffffffffffffffffffffffffffffffffffff16826040515f6040518083038185875af1
  says: the sendValue routine forwards all remaining gas with the ETH
  for:
  - notes
- id: sell-pays-caller
  bytecode: '0xca21fdc7d2cce82bc2534e861bb26bd57463ce40'
  has: 611f733383612fc456
  says: sell sends the sale proceeds to the caller through the same sendValue routine
  for:
  - whose
- id: sell-open
  call: '0xc2bc2bb5e29bca493a21d63e9cf66cd400961e8f'
  fn: sell(uint256)()
  args:
  - 1
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Sell amount exceeds owned amount
  says: sell gets past the 'Public sale ended' check, so the sale is open
  for:
  - evidence-2
- id: sale-balance
  call: '0xc2bc2bb5e29bca493a21d63e9cf66cd400961e8f'
  fn: saleBalance()(uint256)
  is: 3829810634205311
  says: the sale holds 0.00383 ETH
  for:
  - whose
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc2bc2bb5e29bca493a21d63e9cf66cd400961e8f'
  is: 3926531721305506
  says: 'the token holds 0.003927 ETH: the sale balance plus the unclaimed rewards'
  for:
  - whose
- id: rewards-total
  storage: '0xc2bc2bb5e29bca493a21d63e9cf66cd400961e8f'
  slot: '0x16'
  is: '0x596e95c3e4c8'
  says: total rewards 98,331,493,917,896 wei
  for:
  - evidence-2
  - whose
- id: rewards-claimed
  storage: '0xc2bc2bb5e29bca493a21d63e9cf66cd400961e8f'
  slot: '0x17'
  is: '0x176f3b9efa5'
  says: rewards already claimed 1,610,406,817,701 wei, so 96,721,087,100,195 wei remain
  for:
  - evidence-2
  - whose
- id: signer-eoa
  code: '0xd23430aa3546c245c03ec1d3a2ab5d80cd98607e'
  is: empty
  says: the rewards key's account has no code at the block
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0xd23430aa3546c245c03ec1d3a2ab5d80cd98607e'
  is: 0
  says: the rewards key has never sent a transaction
  for:
  - notes
- id: clone-target
  bytecode: '0xc2bc2bb5e29bca493a21d63e9cf66cd400961e8f'
  has: 73bf34b99aa2e64594edc8ba6a44449c41a8514ca95af4
  says: the address delegates every call to 0xbf34b99a
  for:
  - evidence-2
  - proxy_of
  - upgradeable
- id: beacon-imm
  bytecode: '0xbf34b99aa2e64594edc8ba6a44449c41a8514ca9'
  has: 7f00000000000000000000000066a70cb01de32048833a14eb65079564699f342c
  says: 0xbf34b99a asks the beacon 0x66a70cb0 for its implementation and delegates to it
  for:
  - action
  - evidence-2
  - proxy_of
  - upgradeable
- id: beacon-impl
  call: '0x66a70cb01de32048833a14eb65079564699f342c'
  fn: implementation()(address)
  is: '0xca21fdc7d2cce82bc2534e861bb26bd57463ce40'
  says: the beacon points at the code read here
  for:
  - action
  - evidence-2
  - proxy_of
  - upgradeable
- id: beacon-owner
  call: '0x66a70cb01de32048833a14eb65079564699f342c'
  fn: owner()(address)
  is: '0xcf967a708ffa3e0b4d285f29e1ba8852f7ed8382'
  says: the beacon's owner
  for:
  - notes
- id: beacon-upgrade-owner
  call: '0x66a70cb01de32048833a14eb65079564699f342c'
  data: '0x3659cfe6000000000000000000000000ca21fdc7d2cce82bc2534e861bb26bd57463ce40'
  from: '0xcf967a708ffa3e0b4d285f29e1ba8852f7ed8382'
  is: 0x
  says: upgradeTo succeeds when the beacon's owner calls it
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
  - what
- id: beacon-upgrade-other
  call: '0x66a70cb01de32048833a14eb65079564699f342c'
  data: '0x3659cfe6000000000000000000000000ca21fdc7d2cce82bc2534e861bb26bd57463ce40'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7'
  says: upgradeTo reverts with OwnableUnauthorizedAccount for anyone else
  for:
  - justification
  - upgradeable
- id: beacon-owner-nonce
  nonce: '0xcf967a708ffa3e0b4d285f29e1ba8852f7ed8382'
  min: 44
  says: the beacon's owner is a live account that has sent transactions
  for:
  - action
- id: token-name
  call: '0xc2bc2bb5e29bca493a21d63e9cf66cd400961e8f'
  fn: name()(string)
  is: EMN
  says: the token calls itself EMN
  for:
  - name
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c2bc2bb5, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-199, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: EMN token, a clone of a beacon proxy: claimRewards checks every voucher against one rewards key
    written into the code (0xd23430aa); only the beacon owner''s upgrade replaces it, so the row moved from fixed-signer
    to signer-upgrade-only: PQ-17 INFORMATIONAL, liveness, unfixed third-party under the owner''s 2026-12-19 ruling
    (claimants send and cannot make the key vouch). Kept a candidate: the implementation 0xca21fdc7 is unverified,
    so bytecode evidence only. Refuter agreed. Corrections by the reader after the gate: the name is the token''s
    own name() on chain, and proxy_of names the implementation the beacon gives, not the verified BeaconProxy shell.'
- who: "reader-199"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran ok; the beacon gives 0xca21fdc7, unverified, whose code compares the voucher signer with a constant; only the beacon owner can upgrade it, so third-party holds"
  claims: "10f6af2fc08124042358f4590f7988d035b84306d797793cfbc5145c8e8e54cb"
related: []
---

## What happens

This token pays a holder's ETH rewards when the holder submits a voucher signed by one rewards key written into its code. If that key's account takes real code, every claim fails until the beacon's owner installs new code; claimants cannot make the key vouch. An EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0xca21fdc7d2cce82bc2534e861bb26bd57463ce40#code) compares the voucher's signer with one fixed address and reverts with "Invalid signer" otherwise.
- This [token](https://etherscan.io/address/0xc2bc2bb5e29bca493a21d63e9cf66cd400961e8f) runs that code through a beacon whose owner can switch it; its sale is open and 0.0000967 ETH of rewards is unclaimed.

## Reviewer notes

### Mechanism

The address is a minimal clone of 0xbf34b99a, a beacon proxy whose beacon 0x66a70cb0 is a constant in its code; the beacon's implementation() is 0xca21fdc7. claimRewards(uint256,uint8,bytes32,bytes32) builds an EIP-712 digest over a type hash, the caller and a cumulative amount (domain separator in slot 0x18), recovers it with OpenZeppelin's ECDSA (a reverting tryRecover), and requires the result to equal the constant 0xd23430aa, else it reverts with "Invalid signer". It then requires the amount above rewardsClaimed[caller] (slot 0x19 map), caps the increase by slot 0x16 minus slot 0x17 (total and claimed rewards), adds it to slot 0x17 and sends it to the caller with Address.sendValue, all gas forwarded. No function writes the signer: it is a PUSH20 in the code. The beacon's upgradeTo succeeds from its owner 0xcf967a70 (an EOA with an EIP-7702 delegation, nonce 44) and reverts with OwnableUnauthorizedAccount from anyone else. The rewards key 0xd23430aa has no code and nonce 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for the rewards signer: the recovered address goes straight to an equality check with the constant (signer-cmp), with no isValidSignature call between.
- Ruled out: a direct path without the voucher: no other function pays rewards; buy refunds excess ETH and sell pays sale proceeds, neither touches the rewards counters.
- Ruled out: a closed path: sell(1) reverts on the owned amount, not on 'Public sale ended', so the sale is open, and slot 0x17 shows claims were paid.
- Ruled out: the signer key is unset or a contract: it is a nonzero constant with no code at the block.
- Ruled out: a rated issue: the recovery gets all remaining gas, so no fixed gas amount; claimants hold vouchers but the signer gives nothing up by migrating beyond stopping new claims, and the beacon owner can install a new key.
- Ruled out: a separate notice beside this one: the token also has an ERC-20 permit (selector 0xd505accf) whose ECDSA check is a holder's signed shortcut; it is not this card.
- Ruled out: the clone's own owner() 0xca1f5efc is the token's owner, not who can upgrade; the beacon's owner 0xcf967a70 is.
- Ruled out: verified logic: explorers show source only for 0xbf34b99a, OpenZeppelin's BeaconProxy, which reads its beacon for the implementation on every call; the code that checks the voucher, 0xca21fdc7, is not verified, so the card rests on its bytecode.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
