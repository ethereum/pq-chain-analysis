---
id: thrustdaonft-25043786-signed-shortcut-lost
format: 2
title: NFT holders lose signed vote delegation after moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Migration loses signed delegation, but holders can still delegate directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2504378666daa62cfff5b095d0abc803b9842e0b'
  name: ThrustDAONFT
  code: verified
  code_url: https://etherscan.io/address/0x2504378666daa62cfff5b095d0abc803b9842e0b#code
  copies: 2
  family: d4b590710c13fd21bed94ae537964187
  upgradeable: 'no'
  admin: '0xa441d8e42269ee10992a8a06a0b6a84132cb8957'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to prepare direct delegate calls before moving their accounts to real code.
evidence_level: source
checks:
- id: signed
  source: '0x2504378666daa62cfff5b095d0abc803b9842e0b'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 128
  - 158
  has: _delegate(signer, delegatee);
  says: Signed delegation checks expiry and nonce and delegates the recovered holder's voting units.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x2504378666daa62cfff5b095d0abc803b9842e0b'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 120
  - 123
  has: _delegate(account, delegatee);
  says: Direct delegation uses the caller and reaches the same delegation update.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x2504378666daa62cfff5b095d0abc803b9842e0b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 124
  - 154
  has: address signer = ecrecover(hash, v, r, s);
  says: The signature uses ecrecover and a failed recovery is rejected, without ERC-1271 fallback.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x2504378666daa62cfff5b095d0abc803b9842e0b'
  file: contracts/ThrustDAONFT.sol
  lines:
  - 10
  - 33
  has: function safeMint(address to) public onlyOwner
  says: The owner mints sequential NFT IDs; this concrete contract adds no burn or delegation override.
  for:
  - evidence-2
  - what
- id: units
  source: '0x2504378666daa62cfff5b095d0abc803b9842e0b'
  file: '@openzeppelin/contracts/token/ERC721/extensions/ERC721Votes.sol'
  lines:
  - 25
  - 42
  has: return balanceOf(account);
  says: NFT balances provide voting units and minting adjusts their checkpoints.
  for:
  - evidence-2
  - what
- id: first-token
  call: '0x2504378666daa62cfff5b095d0abc803b9842e0b'
  fn: ownerOf(uint256)(address)
  args:
  - 0
  reverts_with: 'ERC721: invalid token ID'
  says: The first sequentially issued NFT does not exist at the pinned block.
  for:
  - what
- id: supply
  call: '0x2504378666daa62cfff5b095d0abc803b9842e0b'
  fn: getPastTotalSupply(uint256)(uint256)
  args:
  - 26438998
  is: 0
  says: The immediately preceding block has no NFT voting units.
  for:
  - notes
- id: owner
  call: '0x2504378666daa62cfff5b095d0abc803b9842e0b'
  fn: owner()(address)
  is: '0xa441d8e42269ee10992a8a06a0b6a84132cb8957'
  says: The account authorized to call safeMint.
  for:
  - evidence-2
  - what
- id: owner-code
  code: '0xa441d8e42269ee10992a8a06a0b6a84132cb8957'
  is: empty
  says: The mint authority is an externally owned account, presumed able to act.
  for:
  - evidence-2
  - what
- id: direct-call
  call: '0x2504378666daa62cfff5b095d0abc803b9842e0b'
  data: '0x5c19a95c0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  is: 0x
  says: A direct delegation call succeeds in pinned state without a signature.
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
- who: r-25043786, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ThrustDAONFT has signed and direct delegation through the same Votes update. NFT voting is not active
    at the block; the owner can create voting units with safeMint. INFORMATIONAL PQ-19 because migration loses only
    signed delegation; holders should prepare direct delegate calls. The refuter agrees; no correction or replay
    claim.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Inherited Votes source gives the same direct delegation update; sequential mint source and pinned NFT and owner reads support the stated inactivity and safeMint reopening."
  claims: "4f79a02ed1bba391b059fc29024073b25c7ec4fbe755ff00db64ba0d03d34262"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Inherited Votes source gives the same direct delegation update; sequential mint source and pinned NFT and owner reads support the stated inactivity and safeMint reopening."
  claims: "4f79a02ed1bba391b059fc29024073b25c7ec4fbe755ff00db64ba0d03d34262"
related: []
---

## What happens

NFT vote delegation is not active at the block; the owner can create voting units with safeMint. Under EIP-8151, holders moving to real code lose delegateBySig but retain direct delegate calls. An EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x2504378666daa62cfff5b095d0abc803b9842e0b#code) recovers the holder; delegate uses the caller instead.
- [safeMint](https://etherscan.io/address/0x2504378666daa62cfff5b095d0abc803b9842e0b#code) lets the owner issue NFTs that carry voting units.

## Reviewer notes

### Mechanism

ThrustDAONFT inherits ERC721Votes and Votes without overriding delegation. Votes.sol 128-145 checks expiry, recovers the EIP-712 signer, consumes its nonce and calls _delegate. Lines 152-158 update the chosen delegate and move balance-based voting units. ECDSA.sol 124-154 rejects failed recovery. EIP-8151 therefore prevents migrated holders using this signature route. Votes.sol 120-123 reaches the same _delegate through the caller. Token 0 does not exist at the pinned block; safeMint starts at that ID and increments sequentially, and the deployed contract exposes no burn method. Historical vote supply at the preceding block is also 0. Thus NFT voting is not active at the block. The owner can issue voting units through safeMint; its account has empty code. No pause, phase, allocation or stored signer guards delegation. Expiry and nonce are per-signature conditions, not a permanent closure.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: Read the refutation checklist: no ERC-1271 or code-size alternative in delegateBySig; direct delegate is the separate caller-authorized route.
- Ruled out: No upgrade or proxy is indicated by the dossier; the constructor and locally inherited code describe this address, not a separate implementation.
- Ruled out: No fixed recovery gas budget in the Solidity ECDSA call; no replay is provided by the dossier, so no execution claim is made.
- Ruled out: Delegation is a holder's revocable choice, not a payment voucher or another party's irrevocable settlement claim.
- Ruled out: The direct delegate eth_call succeeds at the pinned block. A preliminary cast invocation attempted an implicit latest-code lookup rejected by the gateway; the explicit pinned RPC call succeeded.
- Ruled out: No claim about all assets held or ownership of priced holdings is made; whose remains empty. No project attribution is inferred from the token name.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
