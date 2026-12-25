---
id: router-a5c007a0-entry-by-own-signature-only
format: 2
title: Users whose accounts take real code lose this signed transfer route
status: confirmed
severity: INFORMATIONAL
justification: 'Only the whitelisted deployer sends the transfer, for no pay, so a user with real code cannot vouch in it.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa5c007a06227c2a5d173d89b1e636ca00a7c34ae'
  name: router
  code: verified
  code_url: https://etherscan.io/address/0xa5c007a06227c2a5d173d89b1e636ca00a7c34ae#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell users to finish transfers here before their account takes real code; deploy a router that accepts ERC-1271.
evidence_level: source
checks:
- id: recover
  source: '0xa5c007a06227c2a5d173d89b1e636ca00a7c34ae'
  file: router.sol
  lines:
  - 1083
  - 1093
  has: address signer = _hashTypedDataV4(keccak256(abi.encode(
  says: verify recovers the signer from the EIP-712 hash with ECDSA.recover
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xa5c007a06227c2a5d173d89b1e636ca00a7c34ae'
  file: router.sol
  line: 860
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile with all gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sender-check
  source: '0xa5c007a06227c2a5d173d89b1e636ca00a7c34ae'
  file: router.sol
  line: 1095
  has: return _nonces[ct.sender] == ct.nonce && signer == ct.sender;
  says: the recovered signer must equal the sender named in the transfer and the nonce must match
  for:
  - evidence-1
  - what
- id: gate
  source: '0xa5c007a06227c2a5d173d89b1e636ca00a7c34ae'
  file: router.sol
  line: 1105
  has: require(_relayersWhitelist[msg.sender], "Sender is not whitelisted");
  says: only an address on the relayer whitelist can send the call
  for:
  - evidence-2
  - evidence-3
  - justification
  - what
- id: constructor
  source: '0xa5c007a06227c2a5d173d89b1e636ca00a7c34ae'
  file: router.sol
  line: 1078
  has: _relayersWhitelist[msg.sender] = true;
  says: the constructor puts its deployer on the relayer whitelist
  for:
  - evidence-3
  - what
- id: whitelist
  call: '0xa5c007a06227c2a5d173d89b1e636ca00a7c34ae'
  fn: isRelayerWhitelisted(address)(bool)
  args:
  - '0x693f7243e7577a3845364f23d856349f15571856'
  is: true
  says: the deployer address 0x693f7243e7577a3845364f23d856349f15571856 is on the relayer whitelist at the block
  for:
  - evidence-3
  - justification
  - what
- id: pull
  source: '0xa5c007a06227c2a5d173d89b1e636ca00a7c34ae'
  file: router.sol
  lines:
  - 1115
  - 1122
  has: abi.encodeWithSelector( _transferFrom, ct.sender, address(this), ct.amountFromSender));
  says: passing the check pulls the sender's tokens to the router by transferFrom
  for:
  - evidence-2
  - what
- id: bridge
  source: '0xa5c007a06227c2a5d173d89b1e636ca00a7c34ae'
  file: router.sol
  line: 1124
  has: '(bool sent, ) = ct.bridge.call{value: amount}(callDataBridge);'
  says: the router calls the bridge with the amount and calldata given in the call
  for:
  - evidence-2
  - what
- id: no-1271
  selector: '0xa5c007a06227c2a5d173d89b1e636ca00a7c34ae'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 function
  for:
  - action
  - evidence-1
- id: no-1271-magic
  bytecode: '0xa5c007a06227c2a5d173d89b1e636ca00a7c34ae'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 magic value does not appear in the code
  for:
  - action
  - evidence-1
- id: no-owner
  selector: '0xa5c007a06227c2a5d173d89b1e636ca00a7c34ae'
  fn: owner()
  absent: true
  says: the code has no owner getter
  for:
  - notes
- id: no-pause
  selector: '0xa5c007a06227c2a5d173d89b1e636ca00a7c34ae'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - notes
- id: no-upgrade
  selector: '0xa5c007a06227c2a5d173d89b1e636ca00a7c34ae'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code and still recovers an EIP-7702 delegation
  for:
  - action
  - evidence-1
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa5c007a06227c2a5d173d89b1e636ca00a7c34ae'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a5c007a0, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-186, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: router 0xa5c007a0: crossChainTransfer (router.sol 1103-1126) is gated by the relayer whitelist (1105)
    and calls verify (1083-1095), which recovers the signer from the EIP-712 hash (ECDSA, 860) and requires it to
    equal ct.sender with the nonce (1095); passing pulls ct.sender''s tokens by transferFrom (1115-1122) and forwards
    them to the bridge (1124). PQ-21 entry-by-own-signature-only, migration notice, INFORMATIONAL, liveness: a user
    whose account takes real code cannot use the route; only the deployer 0x693f7243e7577a3845364f23d856349f15571856
    (constructor 1078) is on the relayer whitelist and the user''s account is never called before the check, so
    the user cannot vouch; unfixed: no-vouch (lead ruling #4197). No ERC-1271 path, no owner, pause or upgrade;
    the contract holds 0 ETH and the tokens stay in the user''s account. Refuter r-a5c007a0 agreed; refute written
    in the reader session (subagent quota unavailable).'
- who: "reader-186"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by source checks at the block: the relayer whitelist gate, the ECDSA recovery compared with ct.sender, the transferFrom and bridge calls, no ERC-1271 path, and 0 ETH held; the signer is not the caller so no-vouch is right."
  claims: "262b24bc1d031f34130973b574346e8d17422faf32353fd3dc6e59f6aa813b27"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The deployer sends the call and earns nothing, so the signer's wallet has no turn to vouch: no-vouch stays."
  claims: "4ee1fda22cad051fd6bb6472070c44968c59c5b45e30d28dc4fa9ec0ac2df31e"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: gate shows only a whitelisted relayer sends and the relayer is paid nothing while paying the bridge's ETH: a set party, no-vouch holds"
  claims: "4ee1fda22cad051fd6bb6472070c44968c59c5b45e30d28dc4fa9ec0ac2df31e"
related: []
---

## What happens

This router moves a user's tokens across a bridge when a whitelisted relayer submits a transfer the user signed with ECDSA. The relayer is paid nothing and even pays the bridge's ETH, so a user with real code cannot vouch in its call. Only the contract's deployer can send it.

## Evidence

- [verify](https://etherscan.io/address/0xa5c007a06227c2a5d173d89b1e636ca00a7c34ae#code) recovers the signer with ECDSA and requires it to equal the sender named in the transfer; it has no ERC-1271 path, and an EIP-7702 delegation still recovers.
- [crossChainTransfer](https://etherscan.io/address/0xa5c007a06227c2a5d173d89b1e636ca00a7c34ae#code) takes calls only from a whitelisted relayer, pulls the sender's tokens by transferFrom and calls the bridge; the tokens stay in the sender's account until then.
- The [constructor](https://etherscan.io/address/0xa5c007a06227c2a5d173d89b1e636ca00a7c34ae#code) adds only its deployer, 0x693f7243e7577a3845364f23d856349f15571856, to the relayer whitelist; no function changes the list.

## Reviewer notes

### Mechanism

router is a flat verified contract (router.sol lines 1040-1153) with no owner, pause or upgrade. crossChainTransfer (lines 1098-1128) first requires _relayersWhitelist[msg.sender] (line 1105). It then requires verify (lines 1081-1096), which hashes the cTransfer with EIP-712 (_hashTypedDataV4), recovers the signature with OpenZeppelin ECDSA.recover (line 1093; ecrecover at line 860, with all gas) and returns true only when _nonces[ct.sender] == ct.nonce and signer == ct.sender (line 1095). On success it increments the nonce (line 1109), optionally calls permit (lines 1111-1113), calls transferFrom(ct.sender, address(this), ct.amountFromSender) (lines 1115-1122) and calls ct.bridge with amount and callDataBridge (line 1124). The only assignment to _relayersWhitelist is the constructor's _relayersWhitelist[msg.sender] = true (line 1078); the deployer is 0x693f7243e7577a3845364f23d856349f15571856 (creation transaction 0xdb0defd5762d630ef9db3e291c807d1539e5119c108f374aa2a7a3dbc505b2ed), and at the block isRelayerWhitelisted returns true for it and no function adds another relayer. Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so ECDSA.recover reverts and crossChainTransfer cannot run for a sender with real code; a 7702 delegation still recovers. Only the deployer is whitelisted to send crossChainTransfer. It is paid nothing and supplies the bridge's ETH itself (1124), so the signer's wallet has no turn to vouch: `unfixed: no-vouch`.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the code has no isValidSignature selector (0x1626ba7e) and the magic value is absent; verify only uses ECDSA.recover (lines 1081-1096).
- Ruled out: Direct path: the only function that pulls the sender's tokens and calls the bridge is crossChainTransfer (lines 1098-1128), which requires a whitelisted sender (line 1105); sendArrove (lines 1134-1136) approves tokens the router itself holds. verify is view and moves no funds.
- Ruled out: Signature re-checked later (PQ-15): verify runs in the same call that pulls the tokens and calls the bridge.
- Ruled out: Holds nothing: 0 ETH at the block (Multicall3 getEthBalance returns 0); the tokens moved are pulled from the sender's own account by allowance only when the transfer runs.
- Ruled out: Path open: the deployer is on the whitelist at the block (isRelayerWhitelisted returns true), and the code has no pause, owner or upgrade function.
- Ruled out: Recent use not established: the dossier lists no transactions to this address.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's sender ruling of 2026-12-23: the deployer sends the call and earns nothing, so it stays no-vouch.
