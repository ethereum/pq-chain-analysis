---
id: forwarder-f3281221-signed-shortcut-lost
format: 2
title: Forwarder users whose accounts take real code lose relayed requests
status: confirmed
severity: INFORMATIONAL
justification: Only a signer that moves its own account to real code loses the relayed path; targets that trust
  it take direct calls.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf3281221ba95af0c5bbcbd2474ce8c090233133b'
  name: Forwarder
  code: verified
  code_url: https://etherscan.io/address/0xf3281221ba95af0c5bbcbd2474ce8c090233133b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Tell users whose accounts take real code to call the target directly instead of sending requests through
  this forwarder.
evidence_level: source
checks:
- id: rec
  source: '0xf3281221ba95af0c5bbcbd2474ce8c090233133b'
  file: contracts/Forwarder.sol
  line: 158
  has: 'require(tx.origin == DRY_RUN_ADDRESS || digest.recover(sig) == req.from, "FWD: signature mismatch");'
  says: the recovered signer must equal the request's sender
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0xf3281221ba95af0c5bbcbd2474ce8c090233133b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover precompile with all gas
  for:
  - evidence-1
  - what
- id: append
  source: '0xf3281221ba95af0c5bbcbd2474ce8c090233133b'
  file: contracts/Forwarder.sol
  line: 83
  has: bytes memory callData = abi.encodePacked(req.data, req.from);
  says: the target call carries the request's sender appended
  for:
  - evidence-1
- id: callto
  source: '0xf3281221ba95af0c5bbcbd2474ce8c090233133b'
  file: contracts/Forwarder.sol
  line: 86
  has: '(success,ret) = req.to.call{gas : req.gas, value : req.value}(callData);'
  says: the forwarder makes the call to the target itself
  for:
  - notes
- id: nonce-inc
  source: '0xf3281221ba95af0c5bbcbd2474ce8c090233133b'
  file: contracts/Forwarder.sol
  line: 100
  has: 'require(nonces[req.from]++ == req.nonce, "FWD: nonce mismatch");'
  says: execute moves the signer's nonce by one per request
  for:
  - what
- id: nonce-signer
  call: '0xf3281221ba95af0c5bbcbd2474ce8c090233133b'
  fn: getNonce(address)(uint256)
  args:
  - '0x425d3ec2dcebe2c04ba1687504d43afc6be7328d'
  is: '4'
  says: four requests have been executed for this signer
  for:
  - what
- id: no1271
  selector: '0xf3281221ba95af0c5bbcbd2474ce8c090233133b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - action
  - justification
  - what
- id: no1271legacy
  selector: '0xf3281221ba95af0c5bbcbd2474ce8c090233133b'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy isValidSignature(bytes,bytes)
  for:
  - justification
  - what
- id: execute-sel
  selector: '0xf3281221ba95af0c5bbcbd2474ce8c090233133b'
  fn: execute((address,address,uint256,uint256,uint256,bytes,uint256),bytes32,bytes32,bytes,bytes)
  says: the code has the permissionless execute function
  for:
  - notes
- id: trusted
  call: '0xf5c80c305803280b587f8cabbccdc4d9bf522abd'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0xf3281221ba95af0c5bbcbd2474ce8c090233133b'
  is: true
  says: DBXen trusts this forwarder at the block
  for:
  - evidence-2
  - what
- id: ctx
  source: '0xf5c80c305803280b587f8cabbccdc4d9bf522abd'
  file: '@openzeppelin/contracts/metatx/ERC2771Context.sol'
  lines:
  - 24
  - 33
  has: return super._msgSender();
  says: a caller that is not the trusted forwarder is taken as the sender itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ctxsender
  source: '0xf5c80c305803280b587f8cabbccdc4d9bf522abd'
  file: '@openzeppelin/contracts/utils/Context.sol'
  line: 18
  has: return msg.sender;
  says: a direct call acts as its caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: code
  code: '0xf3281221ba95af0c5bbcbd2474ce8c090233133b'
  is: contract
  bytes: 4788
  says: the address runs 4,788 bytes of its own code, not a proxy
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf3281221ba95af0c5bbcbd2474ce8c090233133b'
  is: '0'
  says: the forwarder holds no ETH at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-batch-3rows, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The address is a GSN-style forwarder: execute recovers the signer with ECDSA and requires the result
    to equal the request''s from, then calls the target with that address appended, so a signer whose account takes
    real code loses the relayed path and an EIP-7702 delegation keeps it, while a direct call to the target still
    works. A migration notice, INFORMATIONAL under PQ-19. The card names the one target it checked (DBXen, which
    reports this forwarder as trusted) and says the direct path holds for that target; it says nothing about the
    forwarder''s own holdings. The refuter agreed on every part, including that no request can name an address other
    than the signer as the sender, and the filing check accepted the card.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Forwarder.sol:158 requires digest.recover(sig)==req.from over ecrecover (ECDSA.sol:152) and line 83 appends it; DBXen's burnBatch, claimFees and claimRewards reach their own checks from the signer directly, so PQ-19 fits and the path is live."
  claims: "6007ae5efbd82dbf414dcc27c90bc4ee5566ea31aec71231a545e464ef6fa385"
related: []
---

## What happens

This forwarder relays a signed request when ECDSA recovers the request's sender. A signer whose account takes real code loses the relayed path; a target that trusts it still takes a direct call, and an EIP-7702 delegation keeps working. It is live: it has relayed four requests for one signer.

## Evidence

- [The forwarder](https://etherscan.io/address/0xf3281221ba95af0c5bbcbd2474ce8c090233133b#code) recovers the request's signer with ECDSA, requires that address to be the request's sender, and appends it to the target call.
- [DBXen](https://etherscan.io/address/0xf5c80c305803280b587f8cabbccdc4d9bf522abd#code) trusts this forwarder and, called directly, takes its caller as the sender.

## Reviewer notes

### Mechanism

execute (contracts/Forwarder.sol 64-93) calls _verifySig (141-159), which requires a registered domain and request type (151-152), builds the EIP-712 digest (153-156) and requires digest.recover(sig) == req.from (158). recover is OpenZeppelin ECDSA over the ecrecover precompile (ECDSA.sol 152): under EIP-8151 a req.from with real code recovers nothing, OpenZeppelin reads that as an invalid signature and execute reverts. execute then increments nonces[req.from] (100) and calls req.to with req.data and req.from appended (83-86), so DBXen, which names this forwarder as its trusted forwarder, reads the signer as its caller. verify (52-61) makes the same check without acting. The code has one recovery site, no ERC-1271 selector, and its compiled selectors are execute, verify, the two registration functions, getNonce, the four public getters and _getEncoded: no owner, pause, upgrade or sweep. Anyone can register a domain and a request type (104-132), so the path is open to any signer. One signer's nonce is 4 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: neither isValidSignature(bytes32,bytes) nor isValidSignature(bytes,bytes) selector is in the code, so a signer with real code is never asked another way.
- Ruled out: A fixed gas amount: the recovery is Solidity ecrecover with all gas (ECDSA.sol 152), so nothing fails on activation day with nobody migrating; the dossier lists no replay of this address's transactions.
- Ruled out: A signature another party holds and checks later: the request's signature is checked in the same call that uses it, so this is not a voucher or a channel state.
- Ruled out: A closed or dormant path: execute is external and permissionless (64-93), anyone can register the domain and request type it checks (116-132), and one signer's nonce is 4 at the block, so requests have been relayed and the path stays open.
- Ruled out: A signer other than the recovered one: the only recovery in the code is compared with req.from, the request's own sender (158), and execute calls the target with that sender appended (83), so the forwarder acts for the signer and not for itself.
- Ruled out: A proxy or an unused implementation: the address runs 4,788 bytes of its own code and the code makes no delegatecall.
- Ruled out: Holdings: it holds no ETH at the block (Multicall3 getEthBalance is 0), and the tool reads no priced token.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
