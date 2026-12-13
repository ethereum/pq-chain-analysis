---
id: synapsebridgeadapter-5ba000bb-dvn-escrow
format: 2
title: Synapse's LayerZero adapter releases bridge funds on forgeable DVN signatures
status: confirmed
severity: MEDIUM
justification: Forged keys of two DVNs release the Synapse bridge's funds; a Safe can switch DVNs once post-quantum ones exist.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x5ba000bb06230e0582e111f08e1f2f2f200005ba"
  name: "SynapseBridgeAdapter"
  project: synapse
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5ba000bb06230e0582e111f08e1f2f2f200005ba#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x67f60b0891ebd842ebe55e4ccca1098d7aac1a55"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move every receive pathway to DVNs that verify post-quantum signatures, once such DVNs exist.
evidence_level: onchain
checks:
- {"id": "mint", "source": "0x5ba000bb06230e0582e111f08e1f2f2f200005ba", "file": "src/SynapseBridgeAdapter.sol", "line": 143, "has": "ISynapseBridge(cachedBridge).mint(to, token, amount, 0, guid);", "says": "a delivered message makes the bridge mint a mint-burn token to the recipient", "for": ["what", "evidence-1"]}
- {"id": "withdraw", "source": "0x5ba000bb06230e0582e111f08e1f2f2f200005ba", "file": "src/SynapseBridgeAdapter.sol", "line": 145, "has": "ISynapseBridge(cachedBridge).withdraw(to, token, amount, 0, guid);", "says": "or withdraw a held token to the recipient", "for": ["what", "evidence-1"]}
- {"id": "bridge", "call": "0x5ba000bb06230e0582e111f08e1f2f2f200005ba", "fn": "bridge()(address)", "is": "0x2796317b0ff8538f253012862c06787adfb8ceb6", "says": "the adapter's bridge is SynapseBridge", "for": ["evidence-1"]}
- {"id": "nodegroup", "call": "0x2796317b0ff8538f253012862c06787adfb8ceb6", "fn": "hasRole(bytes32,address)(bool)", "args": ["0xb5c00e6706c3d213edd70ff33717fac657eacc5fe161f07180cf1fcab13cc4cd", "0x5ba000bb06230e0582e111f08e1f2f2f200005ba"], "is": true, "says": "the adapter holds SynapseBridge's NODEGROUP_ROLE", "for": ["what", "evidence-1"]}
- {"id": "ngcheck", "source": "0x5b0000258c622551a1c7c45b9f860ef90200005b", "file": "contracts/bridge/SynapseBridge.sol", "line": 236, "has": "require(hasRole(NODEGROUP_ROLE, msg.sender), \"Caller is not a node group\");", "says": "withdraw needs only that role, an unused kappa and the bridge not paused", "for": ["evidence-1", "notes"]}
- {"id": "notpaused", "call": "0x2796317b0ff8538f253012862c06787adfb8ceb6", "fn": "paused()(bool)", "is": false, "says": "SynapseBridge is not paused", "for": ["what", "evidence-1"]}
- {"id": "synmint", "call": "0x0f2d719407fdbeff09d87557abb7232601fd9f29", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6", "0x2796317b0ff8538f253012862c06787adfb8ceb6"], "is": true, "says": "SynapseBridge can mint SYN", "for": ["evidence-1"]}
- {"id": "syntype", "call": "0x5ba000bb06230e0582e111f08e1f2f2f200005ba", "fn": "getTokenType(address)(uint8)", "args": ["0x0f2d719407fdbeff09d87557abb7232601fd9f29"], "is": 1, "says": "SYN is a mint-burn token for the adapter", "for": ["evidence-1"]}
- {"id": "wethtype", "call": "0x5ba000bb06230e0582e111f08e1f2f2f200005ba", "fn": "getTokenType(address)(uint8)", "args": ["0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"], "is": 2, "says": "WETH is withdrawn from the bridge", "for": ["evidence-1"]}
- {"id": "nusdtype", "call": "0x5ba000bb06230e0582e111f08e1f2f2f200005ba", "fn": "getTokenType(address)(uint8)", "args": ["0x1b84765de8b7566e4ceaf4d0fd3c5af52d3dde4f"], "is": 2, "says": "nUSD is withdrawn from the bridge", "for": ["evidence-1"]}
- {"id": "weth", "call": "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2", "fn": "balanceOf(address)(uint256)", "args": ["0x2796317b0ff8538f253012862c06787adfb8ceb6"], "is": 303964924409296262984, "says": "SynapseBridge holds about 304 WETH", "for": ["evidence-1"]}
- {"id": "nusd", "call": "0x1b84765de8b7566e4ceaf4d0fd3c5af52d3dde4f", "fn": "balanceOf(address)(uint256)", "args": ["0x2796317b0ff8538f253012862c06787adfb8ceb6"], "is": 1845696077107857865748727, "says": "and about 1,845,696 nUSD (18 decimals)", "for": ["evidence-1"]}
- {"id": "uln-30102", "call": "0xc02ab410f0734efa3f14628780e6e695156024c2", "data": "0x43ea4fa90000000000000000000000005ba000bb06230e0582e111f08e1f2f2f200005ba0000000000000000000000000000000000000000000000000000000000007596", "is": "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000006400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000", "says": "messages from eid 30102 (BNB Chain) need both DVNs 0x589dedbd and 0xa59ba433, no optional ones", "for": ["what", "evidence-2"]}
- {"id": "peer-30102", "call": "0x5ba000bb06230e0582e111f08e1f2f2f200005ba", "fn": "peers(uint32)(bytes32)", "args": [30102], "is": "0x0000000000000000000000005ba000bb06230e0582e111f08e1f2f2f200005ba", "says": "eid 30102 has a peer", "for": ["evidence-2", "notes"]}
- {"id": "lib-30102", "call": "0x1a44076050125825900e736c501f859c50fe728c", "fn": "getReceiveLibrary(address,uint32)(address,bool)", "args": ["0x5ba000bb06230e0582e111f08e1f2f2f200005ba", 30102], "is": ["0xc02ab410f0734efa3f14628780e6e695156024c2", false], "says": "eid 30102 uses ReceiveUln302, set for this app rather than inherited as the default", "for": ["evidence-2", "notes"]}
- {"id": "uln-30106", "call": "0xc02ab410f0734efa3f14628780e6e695156024c2", "data": "0x43ea4fa90000000000000000000000005ba000bb06230e0582e111f08e1f2f2f200005ba000000000000000000000000000000000000000000000000000000000000759a", "is": "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000006400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000", "says": "messages from eid 30106 (Avalanche) need both DVNs 0x589dedbd and 0xa59ba433, no optional ones", "for": ["what", "evidence-2"]}
- {"id": "peer-30106", "call": "0x5ba000bb06230e0582e111f08e1f2f2f200005ba", "fn": "peers(uint32)(bytes32)", "args": [30106], "is": "0x0000000000000000000000005ba000bb06230e0582e111f08e1f2f2f200005ba", "says": "eid 30106 has a peer", "for": ["evidence-2", "notes"]}
- {"id": "lib-30106", "call": "0x1a44076050125825900e736c501f859c50fe728c", "fn": "getReceiveLibrary(address,uint32)(address,bool)", "args": ["0x5ba000bb06230e0582e111f08e1f2f2f200005ba", 30106], "is": ["0xc02ab410f0734efa3f14628780e6e695156024c2", false], "says": "eid 30106 uses ReceiveUln302, set for this app rather than inherited as the default", "for": ["evidence-2", "notes"]}
- {"id": "uln-30109", "call": "0xc02ab410f0734efa3f14628780e6e695156024c2", "data": "0x43ea4fa90000000000000000000000005ba000bb06230e0582e111f08e1f2f2f200005ba000000000000000000000000000000000000000000000000000000000000759d", "is": "0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000c800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000", "says": "messages from eid 30109 (Polygon) need both DVNs 0x589dedbd and 0xa59ba433, no optional ones", "for": ["what", "evidence-2"]}
- {"id": "peer-30109", "call": "0x5ba000bb06230e0582e111f08e1f2f2f200005ba", "fn": "peers(uint32)(bytes32)", "args": [30109], "is": "0x0000000000000000000000005ba000bb06230e0582e111f08e1f2f2f200005ba", "says": "eid 30109 has a peer", "for": ["evidence-2", "notes"]}
- {"id": "lib-30109", "call": "0x1a44076050125825900e736c501f859c50fe728c", "fn": "getReceiveLibrary(address,uint32)(address,bool)", "args": ["0x5ba000bb06230e0582e111f08e1f2f2f200005ba", 30109], "is": ["0xc02ab410f0734efa3f14628780e6e695156024c2", false], "says": "eid 30109 uses ReceiveUln302, set for this app rather than inherited as the default", "for": ["evidence-2", "notes"]}
- {"id": "uln-30110", "call": "0xc02ab410f0734efa3f14628780e6e695156024c2", "data": "0x43ea4fa90000000000000000000000005ba000bb06230e0582e111f08e1f2f2f200005ba000000000000000000000000000000000000000000000000000000000000759e", "is": "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000006400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000", "says": "messages from eid 30110 (Arbitrum) need both DVNs 0x589dedbd and 0xa59ba433, no optional ones", "for": ["what", "evidence-2"]}
- {"id": "peer-30110", "call": "0x5ba000bb06230e0582e111f08e1f2f2f200005ba", "fn": "peers(uint32)(bytes32)", "args": [30110], "is": "0x0000000000000000000000005ba000bb06230e0582e111f08e1f2f2f200005ba", "says": "eid 30110 has a peer", "for": ["evidence-2", "notes"]}
- {"id": "lib-30110", "call": "0x1a44076050125825900e736c501f859c50fe728c", "fn": "getReceiveLibrary(address,uint32)(address,bool)", "args": ["0x5ba000bb06230e0582e111f08e1f2f2f200005ba", 30110], "is": ["0xc02ab410f0734efa3f14628780e6e695156024c2", false], "says": "eid 30110 uses ReceiveUln302, set for this app rather than inherited as the default", "for": ["evidence-2", "notes"]}
- {"id": "uln-30184", "call": "0xc02ab410f0734efa3f14628780e6e695156024c2", "data": "0x43ea4fa90000000000000000000000005ba000bb06230e0582e111f08e1f2f2f200005ba00000000000000000000000000000000000000000000000000000000000075e8", "is": "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000006400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000", "says": "messages from eid 30184 (Base) need both DVNs 0x589dedbd and 0xa59ba433, no optional ones", "for": ["what", "evidence-2"]}
- {"id": "peer-30184", "call": "0x5ba000bb06230e0582e111f08e1f2f2f200005ba", "fn": "peers(uint32)(bytes32)", "args": [30184], "is": "0x0000000000000000000000005ba000bb06230e0582e111f08e1f2f2f200005ba", "says": "eid 30184 has a peer", "for": ["evidence-2", "notes"]}
- {"id": "lib-30184", "call": "0x1a44076050125825900e736c501f859c50fe728c", "fn": "getReceiveLibrary(address,uint32)(address,bool)", "args": ["0x5ba000bb06230e0582e111f08e1f2f2f200005ba", 30184], "is": ["0xc02ab410f0734efa3f14628780e6e695156024c2", false], "says": "eid 30184 uses ReceiveUln302, set for this app rather than inherited as the default", "for": ["evidence-2", "notes"]}
- {"id": "ecdsa-589dedbd", "source": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "DVN 0x589dedbd recovers its signers with ECDSA", "for": ["what", "justification", "evidence-2"]}
- {"id": "quorum-589dedbd", "call": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "fn": "quorum()(uint64)", "is": 2, "says": "it needs 2 signatures", "for": ["notes"]}
- {"id": "ecdsa-a59ba433", "source": "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "DVN 0xa59ba433 recovers its signers with ECDSA", "for": ["what", "justification", "evidence-2"]}
- {"id": "quorum-a59ba433", "call": "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5", "fn": "quorum()(uint64)", "is": 1, "says": "it needs 1 signature", "for": ["notes"]}
- {"id": "receive-source", "source": "0xc02ab410f0734efa3f14628780e6e695156024c2", "file": "contracts/uln/ReceiveUlnBase.sol", "line": 110, "has": "uint8 threshold = _config.optionalDVNThreshold;", "says": "verification requires every required DVN and the optional threshold", "for": ["what", "notes"]}
- {"id": "delegate", "call": "0x1a44076050125825900e736c501f859c50fe728c", "fn": "delegates(address)(address)", "is": "0x67f60b0891ebd842ebe55e4ccca1098d7aac1a55", "args": ["0x5ba000bb06230e0582e111f08e1f2f2f200005ba"], "says": "the endpoint delegate that can change the adapter's config", "for": ["evidence-3", "action", "justification"]}
- {"id": "delegate-source", "source": "0x1a44076050125825900e736c501f859c50fe728c", "file": "contracts/EndpointV2.sol", "line": 356, "has": "if (msg.sender != _oapp && msg.sender != delegates[_oapp]) revert Errors.LZ_Unauthorized();", "says": "the OApp or its delegate can change its configuration", "for": ["evidence-3", "action", "justification"]}
- {"id": "safe-thr", "call": "0x67f60b0891ebd842ebe55e4ccca1098d7aac1a55", "fn": "getThreshold()(uint256)", "is": 2, "says": "the delegate is a Safe needing 2 signatures", "for": ["evidence-3"]}
- {"id": "safe-owners", "call": "0x67f60b0891ebd842ebe55e4ccca1098d7aac1a55", "fn": "getOwners()(address[])", "is": ["0x6ef17a2bc5537dde7275d461c01a62a12cf81f75", "0x9ce9dc8b12e264f00e80f35326040c75201c38f3", "0x0d745ad687f2b1e1941569f09f612f60ad4ad5bc"], "says": "of 3 owners", "for": ["evidence-3"]}
- {"id": "team", "ref": "https://github.com/synapsecns/sanguine/blob/7c8126288846909d65660c4018b042eb5a498d32/packages/contracts-adapter/deployments/ethereum/SynapseBridgeAdapter.json", "says": "Synapse's own deployment file lists this address as its Ethereum SynapseBridgeAdapter", "for": ["project"]}
sources:
- who: "skylenet:T-01a261d8-b065-7686-84b2-a0cefe093544"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all five pathways need DVNs 0x589dedbd and 0xa59ba433, both ECDSA multisigs (MultiSig.sol 91); the adapter holds NODEGROUP_ROLE on the unpaused SynapseBridge; a 2-of-3 Safe delegate can change DVNs"
  claims: "9a76bc05eb729fe1cf89aca55276529d526bb80b14c4311ce3bfac97a7f21341"
related:
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter brings Synapse bridge transfers in: on a delivered message the live, unpaused Synapse bridge withdraws a held token or mints SYN to the recipient. Every pathway needs two DVNs that check ECDSA signer keys, which a quantum computer could forge.

## Evidence

- The [adapter](https://etherscan.io/address/0x5ba000bb06230e0582e111f08e1f2f2f200005ba#code) holds the node-group role of the [Synapse bridge](https://etherscan.io/address/0x2796317b0ff8538f253012862c06787adfb8ceb6), which holds about 304 WETH and 1,845,696 nUSD and can mint SYN.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs the same two ECDSA DVNs on all five pathways read (BNB Chain, Avalanche, Polygon, Arbitrum, Base).
- Its endpoint delegate, a [2-of-3 Safe](https://etherscan.io/address/0x67f60b0891ebd842ebe55e4ccca1098d7aac1a55), can set other DVNs.

## Reviewer notes

### Mechanism

The endpoint calls lzReceive once ReceiveUln302 has committed a packet, which needs every required DVN (ReceiveUlnBase 90-123). _lzReceive (SynapseBridgeAdapter 119-148) decodes recipient, source token and amount, maps the token, and calls SynapseBridge.mint for a mint-burn token or withdraw for a held one, with fee 0 and the guid as kappa. SynapseBridge (proxy, code 0x5b000025) checks only NODEGROUP_ROLE, an unused kappa and pause. For eids 30102, 30106, 30109, 30110 and 30184 the config requires DVNs 0x589dedbd (quorum 2) and 0xa59ba433 (quorum 1), both ECDSA multisigs with their own cards. The delegate Safe can set other DVNs through EndpointV2.setConfig once DVN operators ship post-quantum ones: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,590,000: 10,604 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,590,000: 0x67f60b0891ebd842ebe55e4ccca1098d7aac1a55
- Sourcify/Blockscout for 0x5ba000bb06230e0582e111f08e1f2f2f200005ba: verified, name SynapseBridgeAdapter
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Pathways read: the five source chains seen in the adapter's TokenReceived and TokenSent events; others were not searched.
- The bridge also holds about 852.6 gOHM, 3.11M HIGH and 7.79M SPEC, each withdraw-type for the adapter, and 5.61 ETH (read, not checked here).
- SynapseBridge's other node-group holders call it directly by role, with no signature check in the contract; out of scope here (decision #362).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judgment written for issue #1435; proposed MEDIUM.
- 2026-12-10: confirmed for #1502 (parithosh:01a257ba-645f); What happens now states the path is live (the bridge is not paused); MEDIUM kept.
