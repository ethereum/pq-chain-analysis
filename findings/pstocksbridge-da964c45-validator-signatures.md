---
id: pstocksbridge-da964c45-validator-signatures
format: 2
title: PStocks bridge mints its token on one validator's ECDSA signature
status: confirmed
severity: MEDIUM
justification: One forged validator key mints unbacked PSTOCKS on Ethereum; no upgrade, so the fix is a new bridge given the mint role.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xda964c450c94b2920d0e0321d77056ef36f9667e"
  name: "PStocksBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xda964c450c94b2920d0e0321d77056ef36f9667e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x315f93b9037ccfbbc5f35d92e930f6560713e9df"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Pause the bridge, deploy one that checks post-quantum validator signatures, and move the token's minter role to it.
evidence_level: source
checks:
- id: recover
  source: '0xda964c450c94b2920d0e0321d77056ef36f9667e'
  file: src/PStocksBridge.sol
  line: 168
  has: address signer = ECDSA.recover(digest, sigs[i]);
  says: each signature is recovered with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: member
  source: '0xda964c450c94b2920d0e0321d77056ef36f9667e'
  file: src/PStocksBridge.sol
  line: 170
  has: if (signer <= last || !isValidator[signer]) revert BadSignatures();
  says: the recovered address must be a stored validator, in ascending order
  for:
  - what
  - evidence-1
- id: threshold
  call: '0xda964c450c94b2920d0e0321d77056ef36f9667e'
  fn: threshold()(uint256)
  is: 1
  says: one validator signature is enough
  for:
  - what
  - evidence-1
- id: remote
  call: '0xda964c450c94b2920d0e0321d77056ef36f9667e'
  fn: isHomeChain()(bool)
  is: 'false'
  says: Ethereum is a remote chain for this bridge, where it mints
  for:
  - what
  - evidence-2
- id: mint
  source: '0xda964c450c94b2920d0e0321d77056ef36f9667e'
  file: src/PStocksBridge.sol
  line: 149
  has: else IBridgedToken(address(token)).mint(to, amount);
  says: on a remote chain a signed transfer mints the token to the recipient
  for:
  - what
  - evidence-2
  - justification
- id: burnout
  source: '0xda964c450c94b2920d0e0321d77056ef36f9667e'
  file: src/PStocksBridge.sol
  line: 132
  has: if (!isHomeChain()) IBridgedToken(address(token)).burn(amount);
  says: holders burn the token here to bridge it out
  for:
  - whose
  - evidence-2
- id: paused
  call: '0xda964c450c94b2920d0e0321d77056ef36f9667e'
  fn: paused()(bool)
  is: 'false'
  says: the bridge is not paused
  for:
  - notes
- id: setter
  source: '0xda964c450c94b2920d0e0321d77056ef36f9667e'
  file: src/PStocksBridge.sol
  line: 92
  has: function setValidator(address v, bool enabled) external onlyOwner {
  says: the owner sets validators, which are ECDSA keys
  for:
  - evidence-3
  - notes
- id: noupgrade
  source: '0xda964c450c94b2920d0e0321d77056ef36f9667e'
  file: src/PStocksBridge.sol
  line: 40
  has: contract PStocksBridge is Ownable2Step, Pausable, ReentrancyGuard, EIP712 {
  says: the bridge inherits no upgrade mechanism
  for:
  - evidence-3
  - justification
- id: token
  call: '0xda964c450c94b2920d0e0321d77056ef36f9667e'
  fn: token()(address)
  is: '0x1010101025e8183d66cb163fbf89c04dc94c2259'
  says: the token this bridge mints is 0x1010101025e8183d66cb163fbf89c04dc94c2259
  for:
  - what
- id: minter
  call: '0x1010101025e8183d66cb163fbf89c04dc94c2259'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xda964c450c94b2920d0e0321d77056ef36f9667e'
  is: true
  says: the bridge holds the PSTOCKS token's minter role at the block
  for:
  - what
  - evidence-2
- id: tokenadmin
  call: '0x1010101025e8183d66cb163fbf89c04dc94c2259'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x315f93b9037ccfbbc5f35d92e930f6560713e9df'
  is: true
  says: the bridge's owner holds the token's admin role, so it can grant minting to another bridge
  for:
  - justification
  - action
- id: notpaused
  call: '0xda964c450c94b2920d0e0321d77056ef36f9667e'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused at the block
  for:
  - notes
- id: outbound
  call: '0xda964c450c94b2920d0e0321d77056ef36f9667e'
  fn: outboundNonce()(uint256)
  is: '0'
  says: no transfer has left Ethereum through this bridge at the block
  for:
  - notes
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a262dd-75f5-7758-8658-351f94a2aa31, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all claims settled: threshold()=1, ECDSA.recover (line 168) gates mint (149) on the not-paused bridge holding minter role, no upgrade in line 40 inheritance"
  claims: "2ad46c79d56d29d4d3614b2f5f8708ae66a3d2b34f5b6c20984cebb889662298"
related: []
---

## What happens

On Ethereum this bridge mints PSTOCKS to a recipient when its validators sign the transfer with ECDSA; one signature is enough today, and holders burn the token to bridge out. A quantum attacker who derives the validator key can mint any amount to itself and bridge it out against the other chains.

## Evidence

- [_checkSignatures](https://etherscan.io/address/0xda964c450c94b2920d0e0321d77056ef36f9667e#code) recovers each signature with ECDSA; one stored validator meets the threshold.
- [bridgeIn](https://etherscan.io/address/0xda964c450c94b2920d0e0321d77056ef36f9667e#code) then mints the signed amount to the recipient, since Ethereum is not the token's home chain.
- The [bridge](https://etherscan.io/address/0xda964c450c94b2920d0e0321d77056ef36f9667e#code) has no upgrade; the owner can only set other ECDSA validators or pause it.

## Reviewer notes

### Mechanism

bridgeIn (PStocksBridge.sol 138-151, any caller, whenNotPaused) marks the source nonce processed, builds the EIP-712 transfer digest and calls _checkSignatures (163-175): at least threshold (1) signatures, each recovered with OpenZeppelin ECDSA (168) and a stored validator in ascending order (170). isHomeChain() is false here, so it mints the bridged token to the recipient (149). bridgeOut (127-132) takes and burns holders' tokens. setValidator (92) and setThreshold are onlyOwner; the contract inherits Ownable2Step, Pausable, ReentrancyGuard and EIP712, with no upgrade. At the block the bridge is not paused and holds the token's minter role, and the owner holds the token's admin role, so it can move minting to a new bridge. outboundNonce is 0: nobody has bridged out from Ethereum yet, so the validator's key may not have signed for this chain; it is exposed once it signs. Rated MEDIUM (exposure rubric, step 3): no upgrade; the fix is a new deployment that the token admin gives the minter role.

### Checks

- eth_getCode at block 26,600,000: 5,925 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0x315f93b9037ccfbbc5f35d92e930f6560713e9df
- Sourcify/Blockscout for 0xda964c450c94b2920d0e0321d77056ef36f9667e: verified, name PStocksBridge
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- Project left empty: no check names the team.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked by a second reader (task #1578): mint role, token admin and pause read; fix restated as moving the minter role; MEDIUM kept, confirmed.
