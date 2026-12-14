---
id: bridgehead-78608813-signer-key
format: 2
title: BridgeHead releases bridged NFTs on one allowed signer's ECDSA signature
status: confirmed
severity: MEDIUM
justification: Forging the allowed signer's key exits the bridged NFTs; the fix is the control key moving them to a new bridge.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x78608813de5852bbec6a07116026b369ebe18c47"
  name: "BridgeHead"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x78608813de5852bbec6a07116026b369ebe18c47#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move users to a new bridge that checks post-quantum signatures.
evidence_level: source
checks:
- id: ecdsa
  source: '0x78608813de5852bbec6a07116026b369ebe18c47'
  file: BridgeHead.sol
  line: 1868
  has: address signer = ECDSA.recover(hash, _signatures[i]);
  says: each signature is recovered with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: allowed
  source: '0x78608813de5852bbec6a07116026b369ebe18c47'
  file: BridgeHead.sol
  line: 1869
  has: require(allowedSigner[signer]
  says: the recovered address must be an allowed signer
  for:
  - what
  - evidence-1
- id: minsig
  call: '0x78608813de5852bbec6a07116026b369ebe18c47'
  fn: minSignatures()(uint256)
  is: '1'
  says: one signature is enough at the block
  for:
  - what
  - justification
- id: setter
  source: '0x78608813de5852bbec6a07116026b369ebe18c47'
  file: BridgeHead.sol
  lines:
  - 1749
  - 1752
  has: onlyBridgeControl
  says: setAllowedSigners sets or clears signers and only the control key may call it
  for:
  - justification
  - notes
- id: control
  call: '0x78608813de5852bbec6a07116026b369ebe18c47'
  fn: bridgeControl()(address)
  is: '0x08101aaddb92c015cc317a9f6f5eba5bff09e3f1'
  says: the control key is this account
  for:
  - notes
- id: pay
  source: '0x78608813de5852bbec6a07116026b369ebe18c47'
  file: BridgeHead.sol
  line: 1938
  has: token.safeTransferFrom(currentOwner, _recipient, _tokenId);
  says: an approved exit transfers the bridged NFT out to the recipient
  for:
  - what
  - evidence-2
- id: dep
  source: '0x78608813de5852bbec6a07116026b369ebe18c47'
  file: BridgeHead.sol
  line: 1839
  has: IERC721(_tokenAddress).safeTransferFrom(msg.sender, bridgeData.getAddress("tokenHolder"), _tokenId, abi.encode(_otherCha
  says: deposits hold the bridged NFT with the bridge's token holder
  for:
  - whose
  - evidence-3
- id: self-or-bc
  source: '0x78608813de5852bbec6a07116026b369ebe18c47'
  file: BridgeHead.sol
  lines: [1679, 1684]
  has: 'require(msg.sender == address(this) || msg.sender == bridgeData.getAddress("bridgeControl"),'
  says: 'An exit can be run by the bridge itself on a signed message or directly by the bridge control key'
  for:
  - what
  - justification
  - action
  - notes
- id: exit-guard
  source: '0x78608813de5852bbec6a07116026b369ebe18c47'
  file: BridgeHead.sol
  lines: [1890, 1894]
  has: 'onlySelfOrBC'
  says: 'exitERC721 carries that guard'
  for:
  - what
  - notes
- id: rescue
  source: '0x78608813de5852bbec6a07116026b369ebe18c47'
  file: BridgeHead.sol
  lines: [2066, 2072]
  has: 'erc20Token.transfer(_to, erc20Token.balanceOf(address(this)));'
  says: 'rescueToken sends the heads whole balance of a token to an address the token assignment key names'
  for:
  - notes
- id: holder
  call: '0x0884fc15e31b1b634732e140cb3f94b3cbfdd1c5'
  fn: getAddress(string)(address)
  args:
  - 'tokenHolder'
  is: '0x02e4103b8a3c55acddf298311a9928f9fe27822c'
  says: 'The token holder that keeps the deposited NFTs is 0x02e4103b'
  for:
  - what
  - notes
- id: assign
  call: '0x0884fc15e31b1b634732e140cb3f94b3cbfdd1c5'
  fn: getAddress(string)(address)
  args:
  - 'tokenAssignmentControl'
  is: '0x596e620e175c2c37a5f35a41d9f2305a991ffc89'
  says: 'The token assignment key is 0x596e620e'
  for:
  - notes
- id: control-code
  code: '0x08101aaddb92c015cc317a9f6f5eba5bff09e3f1'
  is: empty
  says: 'The bridge control key has no code; it is an ECDSA key'
  for:
  - notes
- id: holding
  call: '0x2b591e99afe9f32eaa6214f7b7629768c40eeb39'
  fn: balanceOf(address)(uint256)
  args:
  - '0x78608813de5852bbec6a07116026b369ebe18c47'
  is: 100000000
  says: 'The head holds 1 of the token 0x2b591e99 (8 decimals) at the block'
  for:
  - notes
- id: exit-on
  call: '0x78608813de5852bbec6a07116026b369ebe18c47'
  fn: exitEnabled()(bool)
  is: 'true'
  says: 'Exits are enabled at the block'
  for:
  - notes
sources:
- who: "skylenet:T-01a26228-ff04-7076-97d4-f9ce8db585de"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Card matches source and state at block 26,600,000: operator-key ECDSA path, holdings by balanceOf, exits read in source; MEDIUM by step 3"
  claims: "49b619b7d421971d9c71dd1c03016c5cc98e4895faab6b52ff693ca60ab574be"
related: []
---

## What happens

The bridge head releases the NFTs its token holder keeps on an exit message approved by a single allowed signer's ECDSA signature, or on a direct call from its control key, also an ECDSA key. Forging the signer's key exits whatever the holder keeps.

## Evidence

- [processExitData](https://etherscan.io/address/0x78608813de5852bbec6a07116026b369ebe18c47#code) needs minSignatures, one, recovered with ECDSA and marked in allowedSigner.
- An approved exit [transfers](https://etherscan.io/address/0x78608813de5852bbec6a07116026b369ebe18c47#code) the NFT out to the recipient.
- [deposit](https://etherscan.io/address/0x78608813de5852bbec6a07116026b369ebe18c47#code) holds the bridged NFT with the bridge's token holder.

## Reviewer notes

### Mechanism

processExitData (BridgeHead.sol 1852-1878) needs at least minSignatures, one, signatures, recovers each with ECDSA.recover and requires allowedSigner[signer] in ascending order, then runs the payload against itself — exitERC721 (1890-) transfers the NFT from its current owner to the recipient (1938), and the ERC-1155 exits do the same for batches. deposit (1839) holds the bridged NFT with the bridge's token holder, so the exits pay users' deposits out. setAllowedSigners is restricted to the bridge's control key. At block 26,600,000 exits are enabled, the head itself holds 1 of the token 0x2b591e99 (unpriced, so value.usd stays 0; rescueToken, 2066-2072, lets the token assignment key 0x596e620e sweep it), and the NFTs sit with the token holder 0x02e4103b. The code is immutable: no proxy, no upgrade selector. Signed messages are not the only exit: the exits are onlySelfOrBC (1679-1684), so the bridge control key 0x08101aad, a plain account, can run them directly, and it also sets the allowed signers. The fix is a new deployment the control key moves the NFTs to. Rated MEDIUM (exposure rubric, step 3): a new deployment, the control key's holder acting.

### Checks

- eth_getCode at block 26,600,000: 18,952 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,600,000: no answer
- Sourcify/Blockscout for 0x78608813de5852bbec6a07116026b369ebe18c47: verified, name BridgeHead
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- balanceOf(head) at block 26,600,000: 1 of the token 0x2b591e99; XATU transfer logs show no other token sent to it. The deposited NFTs are with the token holder, read from bridgeData.
- The control key replaces the allowed signers by a direct call; that installs another ECDSA key and does not end the exposure.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: confirmed by parithosh:01a257b2-46d3; corrected the exit (the control key runs exits directly; rescueToken sweeps tokens) and where the NFTs sit.
