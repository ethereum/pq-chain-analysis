---
id: beaconproxy-a04bf2e4-signer-upgrade-only
format: 2
title: "Holders' ETH rewards lock if the one rewards key takes real code"
status: confirmed
severity: HIGH
justification: "If the key takes real code, holders' ETH rewards lock; only the beacon's live owner can install code with another key."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xa04bf2e4d47cefe079f8bc79ebe075b07dba188a"
  name: "BeaconProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa04bf2e4d47cefe079f8bc79ebe075b07dba188a#code
  proxy_of: "0xbf34b99aa2e64594edc8ba6a44449c41a8514ca9"
  copies: 1
  family:
  upgradeable: 'yes'
  admin: "0x2baa242d67dc66cbea67016ea5de86936f5c854d"
value:
  usd: 1673
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: "Upgrade the beacon to code with a replaceable rewards signer before the rewards key's account takes real code."
evidence_level: bytecode
checks:
- id: signer-cmp
  bytecode: '0xca21fdc7d2cce82bc2534e861bb26bd57463ce40'
  has: 3373d23430aa3546c245c03ec1d3a2ab5d80cd98607e6112fd8287878787612ee9565b73ffffffffffffffffffffffffffffffffffffffff1614
  says: claimRewards puts the caller and the constant 0xd23430aa on the stack, recovers the voucher's signer and compares
    the two for equality
  for:
  - action
  - evidence-1
  - justification
  - what
- id: claim-revert
  call: '0xa04bf2e4d47cefe079f8bc79ebe075b07dba188a'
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
  - whose
  - what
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
  - notes
- id: sell-open
  call: '0xa04bf2e4d47cefe079f8bc79ebe075b07dba188a'
  fn: sell(uint256)()
  args:
  - 1
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Sell amount exceeds owned amount
  says: sell gets past the 'Public sale ended' check, so the sale is open
  for:
  - evidence-2
- id: sale-balance
  call: '0xa04bf2e4d47cefe079f8bc79ebe075b07dba188a'
  fn: saleBalance()(uint256)
  is: 1091691306077874425
  says: the sale holds 1.091691 ETH
  for:
  - whose
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa04bf2e4d47cefe079f8bc79ebe075b07dba188a'
  is: 1102608219138653164
  says: 'the token holds 1.102608 ETH: the sale balance plus the unclaimed rewards'
  for:
  - whose
  - notes
- id: rewards-total
  storage: '0xa04bf2e4d47cefe079f8bc79ebe075b07dba188a'
  slot: '0x16'
  is: '0x0000000000000000000000000000000000000000000000000026c8dfe50812f3'
  says: total rewards 10,916,913,060,778,739 wei
  for:
  - evidence-2
- id: rewards-claimed
  storage: '0xa04bf2e4d47cefe079f8bc79ebe075b07dba188a'
  slot: '0x17'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no rewards claimed yet, so 10,916,913,060,778,739 wei remain
  for:
  - evidence-2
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
  bytecode: '0xa04bf2e4d47cefe079f8bc79ebe075b07dba188a'
  has: 73bf34b99aa2e64594edc8ba6a44449c41a8514ca95af4
  says: the address delegates every call to 0xbf34b99a
  for:
  - upgradeable
  - evidence-2
  - proxy_of
- id: beacon-imm
  bytecode: '0xbf34b99aa2e64594edc8ba6a44449c41a8514ca9'
  has: 7f00000000000000000000000066a70cb01de32048833a14eb65079564699f342c
  says: 0xbf34b99a asks the beacon 0x66a70cb0 for its implementation and delegates to it
  for:
  - upgradeable
  - action
  - evidence-2
  - proxy_of
- id: beacon-impl
  call: '0x66a70cb01de32048833a14eb65079564699f342c'
  fn: implementation()(address)
  is: '0xca21fdc7d2cce82bc2534e861bb26bd57463ce40'
  says: the beacon points at the code read here
  for:
  - upgradeable
  - action
  - evidence-2
  - proxy_of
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
  is: '0x'
  says: upgradeTo succeeds when the beacon's owner calls it
  for:
  - upgradeable
  - action
  - evidence-2
  - justification
  - what
- id: beacon-upgrade-other
  call: '0x66a70cb01de32048833a14eb65079564699f342c'
  data: '0x3659cfe6000000000000000000000000ca21fdc7d2cce82bc2534e861bb26bd57463ce40'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7'
  says: upgradeTo reverts with OwnableUnauthorizedAccount for anyone else
  for:
  - upgradeable
  - justification
- id: beacon-owner-nonce
  nonce: '0xcf967a708ffa3e0b4d285f29e1ba8852f7ed8382'
  min: 44
  says: the beacon's owner is a live account that has sent transactions
  for:
  - action
  is: 44
- id: token-name
  call: '0xa04bf2e4d47cefe079f8bc79ebe075b07dba188a'
  fn: name()(string)
  is: Trump
  says: the token calls itself Trump
  for:
  - notes
- id: actor
  code: "0xcf967a708ffa3e0b4d285f29e1ba8852f7ed8382"
  is: delegation
  target: "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"
  says: "the beacon's owner is a key with an EIP-7702 delegation, so it still sends transactions itself"
  for: [justification, action, notes]
- id: same-code
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x73a04bf2e4d47cefe079f8bc79ebe075b07dba188a3f73c2bc2bb5e29bca493a21d63e9cf66cd400961e8f3f145f5260205ff3"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "this token and emn-c2bc2bb5's token 0xc2bc2bb5 have the same code hash: clones of the same proxy, so of the same beacon and code"
  for: [notes]
- id: eth-exits
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c5acde115344706b69efe3688769076aef01f2d6/rewards-exits/README.md"
  says: "every place where the code sends ETH: only claimRewards pays rewards and counts them as claimed"
  for: [what, notes]
sources:
- who: "skylenet:T-01a2a63e-373a-7215-ab7d-029c9f940799, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
related:
- emn-c2bc2bb5-signer-upgrade-only
reviews:
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signer-cmp and claim-revert settle the one fixed rewards key; beacon-upgrade-owner succeeds and beacon-upgrade-other reverts, so only the beacon owner can install another key."
  claims: "4b83631a9ddca72794b7344ee7767f18c64e26375a24802775045d4073f3a993"
---

## What happens

This token pays a holder's ETH rewards only on a voucher signed by one key written into its code. If that key's account takes real code, every claim fails, and holders can't make the key vouch. No other function pays rewards. Only the beacon's owner can prevent the loss, by installing new code.

## Evidence

- The [contract's code](https://etherscan.io/address/0xca21fdc7d2cce82bc2534e861bb26bd57463ce40#code) compares the voucher's signer with one fixed address and reverts with "Invalid signer" otherwise.
- This [token](https://etherscan.io/address/0xa04bf2e4d47cefe079f8bc79ebe075b07dba188a) runs that code through a beacon whose owner can switch it; its sale is open and 0.0109 ETH of rewards is unclaimed.

## Reviewer notes

### Mechanism

Same code as the card emn-c2bc2bb5-signer-upgrade-only (check `same-code`); its reading of the code applies unchanged to this copy, which has its own state. The code sends ETH in four places: a claim, a sale, the refund of a purchase, and the launch of the trading pool; only claimRewards adds to the claimed rewards (slot 0x17). Values at the block that differ from that card's: sale-balance 1091691306077874425; eth-balance 1102608219138653164; rewards-total 0x0000000000000000000000000000000000000000000000000026c8dfe50812f3; rewards-claimed 0x0000000000000000000000000000000000000000000000000000000000000000; beacon-owner-nonce 44; token-name Trump.

Amended text: those who lose can't make the signer vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Rated HIGH (#6011): the ETH rewards are the holders', only the voucher pays them, and only the beacon owner's upgrade can bring in another key. Rated like emn-c2bc2bb5, which runs the same code.

### Checks

- eth_getCode at block 26,690,000: 45 bytes
- EIP-1167 clone of 0xbf34b99aa2e64594edc8ba6a44449c41a8514ca9 (fixed in the code)
- upgradeable: yes. The clone runs a beacon proxy, and the beacon's owner can switch the implementation (upgradeTo passes from that owner and reverts for others).
- owner() at block 26,690,000: 0x2baa242d67dc66cbea67016ea5de86936f5c854d
- Routescan for 0xa04bf2e4d47cefe079f8bc79ebe075b07dba188a: verified, name BeaconProxy
- Routescan for 0xbf34b99aa2e64594edc8ba6a44449c41a8514ca9: verified, name BeaconProxy
- value at block 26,690,000: 1.10 ETH + 1 priced token = $1,673

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: a copy of the code of emn-c2bc2bb5-signer-upgrade-only, found by the search for copies of the PQ-17 cards' code (#5023).
- 2026-12-24: checked by a second reader (#5142): whose, upgradeable and the token's name filled.
- 2026-12-28: re-rated from INFORMATIONAL to HIGH and moved back to triage/ as a candidate, without its old reviews: users' money comes back only on the signature, and an operator's own choice to pay is no way out for them (the census's rule on #6055; #6011).
- 2026-12-29: who owns the beacon is now read (#6034).
- 2026-12-29: the shared code and every way ETH leaves are now checked (#6034).
