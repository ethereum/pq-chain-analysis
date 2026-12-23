---
id: bridge-4d878e8f-fixed-signer
format: 2
title: Sygma bridge stops if its one MPC signing address takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the MPC address takes real code; nothing can replace it and submitters cannot make
  it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4d878e8fb90178588cda4cf1dccdc9a6d2757089'
  name: Bridge
  project: sygma
  code: verified
  code_url: https://etherscan.io/address/0x4d878e8fb90178588cda4cf1dccdc9a6d2757089#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the MPC signing address free of real code, or move to a bridge whose key can be replaced first.
evidence_level: source
checks:
- id: verify
  source: '0x4d878e8fb90178588cda4cf1dccdc9a6d2757089'
  file: project:/contracts/Bridge.sol
  lines:
  - 421
  - 425
  has: return signer == _MPCAddress;
  says: verify recovers one signature with ECDSA and accepts it only if it is the stored MPC address
  for:
  - evidence-1
  - justification
  - what
- id: execverify
  source: '0x4d878e8fb90178588cda4cf1dccdc9a6d2757089'
  file: project:/contracts/Bridge.sol
  line: 319
  has: if (!verify(proposals, signature)) revert InvalidProposalSigner();
  says: proposals run only when verify passes
  for:
  - what
- id: nogate
  source: '0x4d878e8fb90178588cda4cf1dccdc9a6d2757089'
  file: project:/contracts/Bridge.sol
  line: 317
  has: function executeProposals(Proposal[] memory proposals, bytes calldata signature) public whenNotPaused {
  says: 'executeProposals has no caller gate: whoever holds the signature submits it'
  for:
  - justification
  - what
- id: endkeygen
  source: '0x4d878e8fb90178588cda4cf1dccdc9a6d2757089'
  file: project:/contracts/Bridge.sol
  lines:
  - 361
  - 364
  has: if (_MPCAddress != address(0)) revert MPCAddressIsNotUpdatable();
  says: endKeygen sets the MPC address once and reverts if it is already set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mpcshares
  source: '0x4d878e8fb90178588cda4cf1dccdc9a6d2757089'
  file: project:/contracts/Bridge.sol
  line: 311
  has: signature for the whole array composed of MPC key shares
  says: the signature comes from MPC key shares, held by the bridge's signers
  for:
  - action
- id: deposits
  source: '0x4d878e8fb90178588cda4cf1dccdc9a6d2757089'
  file: project:/contracts/Bridge.sol
  line: 304
  has: Executes a batch of deposit proposals
  says: the proposals executed are deposits users made on other chains
  for:
  - whose
- id: project
  source: '0x4d878e8fb90178588cda4cf1dccdc9a6d2757089'
  file: project:/contracts/Bridge.sol
  line: 1
  has: (c) 2022 Sygma
  says: the verified source names Sygma
  for:
  - project
  - what
- id: mpc
  call: '0x4d878e8fb90178588cda4cf1dccdc9a6d2757089'
  fn: _MPCAddress()(address)
  is: '0x6731987e651675af87442ed2f1719edf937b51d7'
  says: the MPC address is set
  for:
  - evidence-2
- id: mpccode
  code: '0x6731987e651675af87442ed2f1719edf937b51d7'
  is: empty
  says: the MPC address has no code at the block
  for:
  - evidence-2
  - justification
- id: mpcnonce
  nonce: '0x6731987e651675af87442ed2f1719edf937b51d7'
  is: 0
  says: the MPC address has sent no transaction
  for:
  - evidence-2
- id: paused
  call: '0x4d878e8fb90178588cda4cf1dccdc9a6d2757089'
  fn: paused()(bool)
  is: true
  says: the bridge is paused at the block
  for:
  - what
- id: unpause
  source: '0x4d878e8fb90178588cda4cf1dccdc9a6d2757089'
  file: project:/contracts/Bridge.sol
  lines:
  - 150
  - 152
  has: _unpause(_msgSender());
  says: adminUnpauseTransfers unpauses the bridge for an allowed caller once the MPC address is set
  for:
  - what
- id: hasaccess
  call: '0xf433efdf1fb438f9d79d1e71df2c2bdeac95e28e'
  fn: hasAccess(bytes4,address)(bool)
  args:
  - '0xffaac0eb'
  - '0x695bd50cb07ffbd4098b272ce8b52b3c256ca049'
  is: true
  says: the access control lets 0x695b...a049 call adminUnpauseTransfers
  for:
  - what
- id: ac
  call: '0x4d878e8fb90178588cda4cf1dccdc9a6d2757089'
  fn: _accessControl()(address)
  is: '0xf433efdf1fb438f9d79d1e71df2c2bdeac95e28e'
  says: the bridge's access control contract
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4d878e8fb90178588cda4cf1dccdc9a6d2757089'
  is: 0
  says: the bridge holds no ETH
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4d878e8f, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-193, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Sygma Bridge: verify (Bridge.sol 421-425) compares one recovered signer with _MPCAddress, which endKeygen
    sets once (361-364) and no setter or upgrade replaces; executeProposals has no caller gate. PQ-17 INFORMATIONAL
    with unfixed: third-party under the owner''s PQ-17 ruling of 2026-12-19: whoever submits cannot make the key
    vouch. Paused at the block, but an EOA may unpause it, so the path is dormant, not closed; impact liveness (0
    ETH held, adminWithdraw reaches the handlers). Refuter agrees; no corrections.'
- who: "reader-193"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. Sygma Bridge: verify (Bridge.sol 421-425) compares one recovered signer with _MPCAddress, which endKeygen sets once (361-364) and no setter or upgrade replaces; executeProposals has no caller gate. PQ-17 INFORMATIONAL with unfixed: third-party under the owner's PQ-17 ruling of 2026-12-19: whoever submits cannot make the key vouch. Paused at the block, but an EOA may unpause it, so the path is dormant, not closed; impact liveness (0 ETH held, adminWithdraw reaches the handlers). Refuter agrees; no corrections."
  claims: "9a04917db33d07ed8f13166d511d8e3a6a3ed5c28eeac1275e0921bfe80c879c"
related: []
---

## What happens

This Sygma bridge executes transfers from other chains only with an ECDSA signature of one MPC address, set once and never replaceable. Anyone submits those signatures, and cannot make that address vouch: if it takes real code, transfers stop. It is paused at this block; an admin can unpause it.

## Evidence

- [verify](https://etherscan.io/address/0x4d878e8fb90178588cda4cf1dccdc9a6d2757089#code) compares one recovered signer with the stored MPC address; endKeygen sets it once and reverts after.
- The [MPC address](https://etherscan.io/address/0x6731987e651675af87442ed2f1719edf937b51d7) has no real code and has sent no transaction at this block.

## Reviewer notes

### Mechanism

executeProposals (Bridge.sol line 317) has no caller gate, only whenNotPaused; it calls verify (lines 407-426), which hashes the proposals with EIP-712, recovers one signature with OpenZeppelin ECDSA and returns signer == _MPCAddress; a mismatch reverts with InvalidProposalSigner (line 319). On a match each unexecuted proposal goes to the handler mapped to its resourceID. _MPCAddress is written only by endKeygen (lines 361-367), which reverts with MPCAddressIsNotUpdatable once it is set; no other function writes it and the contract is not a proxy. adminChangeAccessControl only changes who may call admin functions, not the key. Under EIP-8151, if the MPC address takes real code, recover yields no address and every proposal reverts; the vouch needs the MPC account's own code to run in the transaction, which a relayer or user submitting the signature cannot make happen.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or second path for a signer with code: verify has none (lines 407-426), and executeProposal (line 296) goes through executeProposals.
- Ruled out: a setter or upgrade for the MPC address: endKeygen reverts once it is set (line 363) and the code is not a proxy.
- Ruled out: path closed for good: the bridge is paused, but adminUnpauseTransfers is open to 0x695b...a049, which the access control grants at the block.
- Ruled out: funds locked by the bridge: it holds 0 ETH; adminWithdraw (lines 235-241) lets the admin pull from handlers, so the card claims no lock and does not say what the handlers hold.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
