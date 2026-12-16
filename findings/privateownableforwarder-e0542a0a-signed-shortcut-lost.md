---
id: privateownableforwarder-e0542a0a-signed-shortcut-lost
format: 2
title: Users whose accounts take real code lose this forwarder's gasless path
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until a user's account takes real code; that user then loses the gasless path, not
  funds.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe0542a0ab39eb36e45a001735f952881ad44511f'
  name: PrivateOwnableForwarder
  code: verified
  code_url: https://etherscan.io/address/0xe0542a0ab39eb36e45a001735f952881ad44511f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x89136f3220bed39c75bc5d0c773367e039412992'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Deploy a replacement forwarder that verifies accounts with code through ERC-1271, so they keep the gasless
  path.
evidence_level: source
checks:
- id: recover
  source: '0xe0542a0ab39eb36e45a001735f952881ad44511f'
  file: src/contracts/gasless/PrivateOwnableForwarder.sol
  lines:
  - 43
  - 45
  has: ).recover(signature);
  says: verify() recovers the request's signer with ECDSA
  for:
  - evidence-1
  - what
- id: from-match
  source: '0xe0542a0ab39eb36e45a001735f952881ad44511f'
  file: src/contracts/gasless/PrivateOwnableForwarder.sol
  line: 46
  has: signer == req.from
  says: verify() requires the recovered signer to be the request's from address
  for:
  - evidence-1
  - justification
  - what
- id: relayer
  source: '0xe0542a0ab39eb36e45a001735f952881ad44511f'
  file: src/contracts/gasless/PrivateOwnableForwarder.sol
  line: 54
  has: require(_relayers[msg.sender], "Not a relayer")
  says: execute() takes a relayed call only from an approved relayer
  for:
  - evidence-2
- id: approve
  source: '0xe0542a0ab39eb36e45a001735f952881ad44511f'
  file: src/contracts/gasless/PrivateOwnableForwarder.sol
  lines:
  - 77
  - 79
  has: function approveRelayer(address relayer) external onlyOwner
  says: only the contract's owner writes the relayer list
  for:
  - action
  - evidence-2
- id: forward
  source: '0xe0542a0ab39eb36e45a001735f952881ad44511f'
  file: src/contracts/gasless/PrivateOwnableForwarder.sol
  lines:
  - 56
  - 60
  has: 'req.to.call{gas: req.gas, value: req.value}('
  says: a relayed call is an ordinary call to the request's target with the request's data and value
  for:
  - evidence-2
  - justification
  - what
- id: ecdsa-zero
  source: '0xe0542a0ab39eb36e45a001735f952881ad44511f'
  file: ECDSA.sol
  lines:
  - 140
  - 141
  has: return (address(0), RecoverError.InvalidSignature);
  says: a recovery that comes back empty makes the signature check revert
  for:
  - what
- id: no-erc1271
  bytecode: '0xe0542a0ab39eb36e45a001735f952881ad44511f'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 signature check for accounts with code
  for:
  - notes
- id: eip-ref
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'the change''s text: a recovery answers only for an account with no code or a 7702 delegation'
  for:
  - what
- id: owner
  call: '0xe0542a0ab39eb36e45a001735f952881ad44511f'
  fn: owner()(address)
  is: '0x89136f3220bed39c75bc5d0c773367e039412992'
  says: the relayer list still has an owner at the block
  for:
  - action
- id: owner-eoa
  code: '0x89136f3220bed39c75bc5d0c773367e039412992'
  is: empty
  says: the owner is an ordinary key, not a contract, so it can still approve relayers
  for:
  - notes
- id: owner-nonce
  nonce: '0x89136f3220bed39c75bc5d0c773367e039412992'
  min: 1
  says: the owner's key has sent transactions and is not a fresh or dead key
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe0542a0ab39eb36e45a001735f952881ad44511f'
  is: 0
  says: the forwarder holds no ETH at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xe0542a0a, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-123, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A minimal gasless forwarder (PrivateOwnableForwarder): each relayed request''s verify recovers
    the signer with ECDSA and requires it to equal the request''s from, so a user whose account takes real code
    loses the gasless path, while the same calls made directly keep working; an EIP-7702 delegation still recovers.
    PQ-19 (signed-shortcut-lost) re-rated LOW to INFORMATIONAL as a migration notice; no fixed-gas angle and no
    ERC-1271 fallback (selector absent). The address is dormant (no call in the study''s 90-day window, 0 ETH) and
    not closed: its owner, a live EOA (nonce 6), can still approve relayers. Author and refuter agree. As the reader''s
    correction at settle I removed the draft''s two questions from the card: the card claims nothing about which
    relayers are approved (only event logs could show, and no creation block is on record for a bounded read), and
    the team is left unestablished with project empty per the lead''s ruling on #209; both stay noted on the task.'
- who: "reader-123"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source confirms verify() recovers with ECDSA, reverts on empty recovery, and requires signer == req.from, with no ERC-1271 and no guard closing the path; no duplicate filed and node checks all ok."
  claims: "1c53188131d1d7848f63588cbc9e08bdb90e3aa7f4de7acac02a0acaa3de0937"
related: []
---

## What happens

The contract relays a user's signed call and requires the recovered signer to be the request's from address. A user whose account holds real code recovers nothing, so their relayed calls revert; an EIP-7702 delegation keeps working. The user can still send that call directly, so nothing is locked.

## Evidence

- verify() recovers the request's signer with ECDSA and requires it to be the request's from address ([code](https://etherscan.io/address/0xe0542a0ab39eb36e45a001735f952881ad44511f#code)).
- execute() takes a relayed call only from a relayer the owner approved, then forwards the user's call ([code](https://etherscan.io/address/0xe0542a0ab39eb36e45a001735f952881ad44511f#code)).

## Reviewer notes

### Mechanism

execute() (lines 49-75) accepts a relayed call only from an address in _relayers, a list only the owner writes through approveRelayer (lines 77-82). verify() (lines 42-47) rebuilds the request's EIP-712 digest and recovers its signer with ECDSA, then requires the nonce to match and the signer to be the request's from address; the recovered address is compared with an argument the relayer supplies, not with a stored key or the caller. The signature library reverts when the recovery precompile comes back empty, which under the change happens whenever the recovered account holds real code, so every relayed call for such a user fails; an account with an EIP-7702 delegation still recovers. The relayed act is an ordinary call to the request's target with the request's data and value (lines 58-60), so the user can make the same call from their own account. The contract holds no ETH, and the owner (an ordinary address that has sent transactions) can still approve relayers, so the dormant state at the block is not permanent.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for accounts with code: verify() only recovers with ECDSA, and the final ERC-1271 selector is absent from the runtime code.
- Ruled out: A closed path: nothing called this address in the 90 days before the block (the study's read) and it holds no ETH, but the owner can still approve relayers, so the state is dormant rather than closed; which relayers are approved only event logs show.
- Ruled out: A sender-gas-limit row: no gas amount is fixed in the code; the relayer sets the outer gas and the user signs only the inner call's limit, and no real transaction of this address is on record to replay.
- Ruled out: Other copies: the study's family table holds this address alone, so no busier copy of the code carries this notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
