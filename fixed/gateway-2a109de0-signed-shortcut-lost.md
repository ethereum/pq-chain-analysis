---
id: gateway-2a109de0-signed-shortcut-lost
format: 2
title: Across Gateway users with real code lose the signed transfer-from path
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a user's account takes real code; the direct transfer-from call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a109de020f4c0f2acfc505429b3801f44b7ab34'
  name: Gateway
  project: across-protocol
  code: verified
  code_url: https://etherscan.io/address/0xbba5e06d00c64637b2adc035b4d534273fe24d26#code
  proxy_of: '0xbba5e06d00c64637b2adc035b4d534273fe24d26'
  copies: 2
  family: 69c205f50ace8c7f7aba03ae3d4bc9c2
  upgradeable: 'yes'
  admin: '0x9a8f92a830a5cb89a3816e3d267cb7791c16b04d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have users whose accounts take real code fund steps with a direct transfer-from entry instead of a signed
  one.
evidence_level: source
checks:
- id: impl
  storage: '0x2a109de020f4c0f2acfc505429b3801f44b7ab34'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000bba5e06d00c64637b2adc035b4d534273fe24d26'
  says: the proxy's EIP-1967 implementation slot names 0xbba5e06d00c64637b2adc035b4d534273fe24d26
  for:
  - evidence-3
  - what
- id: proxy-code
  code: '0x2a109de020f4c0f2acfc505429b3801f44b7ab34'
  is: contract
  bytes: 141
  says: the address holds 141 bytes of proxy code
  for:
  - evidence-3
  - what
- id: domain
  call: '0x2a109de020f4c0f2acfc505429b3801f44b7ab34'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - Gateway
  - '1'
  - 1
  - '0x2a109De020F4c0F2aCFC505429B3801F44B7AB34'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the proxy's EIP-712 domain is Gateway version 1 at this address, so it is initialized
  for:
  - evidence-3
- id: owner
  call: '0x2a109de020f4c0f2acfc505429b3801f44b7ab34'
  fn: owner()(address)
  is: '0x9A8f92a830A5cB89a3816e3D267CB7791c16b04D'
  says: the owner that can upgrade the Gateway is 0x9a8f92a830a5cb89a3816e3d267cb7791c16b04d
  for:
  - evidence-3
- id: owner-code
  code: '0x9a8f92a830a5cb89a3816e3d267cb7791c16b04d'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0x9a8f92a830a5cb89a3816e3d267cb7791c16b04d'
  is: 15194
  says: the owner account has sent 15,194 transactions, so it is live
  for:
  - notes
- id: authorize-upgrade
  source: '0xbba5e06d00c64637b2adc035b4d534273fe24d26'
  file: src/Gateway.sol
  line: 67
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: only the owner can authorize an upgrade of the Gateway
  for:
  - notes
- id: team
  source: '0xbba5e06d00c64637b2adc035b4d534273fe24d26'
  file: src/Gateway.sol
  line: 16
  has: Single upgradeable entry point for all Across V5 step submissions.
  says: the verified source names Across V5 as the protocol this Gateway serves
  for:
  - project
- id: execute-fn
  source: '0xbba5e06d00c64637b2adc035b4d534273fe24d26'
  file: src/Gateway.sol
  lines:
  - 34
  - 38
  has: function execute(Step step, SubmitterInputs calldata submitterInputs, FundingEntry[] calldata funding) external
    payable override
  says: execute is external and payable with no access check
  for:
  - what
- id: funding-loop
  source: '0xbba5e06d00c64637b2adc035b4d534273fe24d26'
  file: src/Gateway.sol
  lines:
  - 50
  - 53
  has: _pullFunding(stepId, funding[i], executor);
  says: execute sends each funding entry to the path's executor through _pullFunding
  for:
  - what
- id: executor
  source: '0xbba5e06d00c64637b2adc035b4d534273fe24d26'
  file: src/Gateway.sol
  lines:
  - 57
  - 59
  has: 'IAcrossV5Executor(executor).executeAcrossV5{value: address(this).balance}('
  says: after funding, the Gateway calls the path's executor
  for:
  - what
- id: type1-const
  source: '0xbba5e06d00c64637b2adc035b4d534273fe24d26'
  file: src/modules/GatewayFunding.sol
  line: 18
  has: uint8 constant FUNDING_TRANSFER_FROM = 1;
  says: FUNDING_TRANSFER_FROM is funding type 1
  for:
  - notes
- id: type1
  source: '0xbba5e06d00c64637b2adc035b4d534273fe24d26'
  file: src/modules/GatewayFunding.sol
  lines:
  - 85
  - 86
  has: _pullTransferFrom(entry.data, to);
  says: funding type 1 routes to the direct transfer-from pull
  for:
  - action
  - evidence-2
  - what
- id: type7-const
  source: '0xbba5e06d00c64637b2adc035b4d534273fe24d26'
  file: src/modules/GatewayFunding.sol
  line: 28
  has: uint8 constant FUNDING_SIGNED_TRANSFER_FROM = 7;
  says: FUNDING_SIGNED_TRANSFER_FROM is funding type 7
  for:
  - notes
- id: type7
  source: '0xbba5e06d00c64637b2adc035b4d534273fe24d26'
  file: src/modules/GatewayFunding.sol
  lines:
  - 98
  - 99
  has: _pullSignedTransferFrom(stepId, entry.data, to);
  says: funding type 7 routes to the signed transfer-from pull
  for:
  - action
  - evidence-1
  - what
- id: other-dispatch
  source: '0xbba5e06d00c64637b2adc035b4d534273fe24d26'
  file: src/modules/GatewayFunding.sol
  lines:
  - 82
  - 104
  has: function _pullFunding(bytes32 stepId, FundingEntry calldata entry, address to) internal {
  says: the funding dispatcher routes permit, Permit2, EIP-3009 and funder entries to external calls
  for:
  - notes
- id: signed-recover
  source: '0xbba5e06d00c64637b2adc035b4d534273fe24d26'
  file: src/modules/GatewayFunding.sol
  line: 207
  has: address signer = ECDSA.recover(digest, signature);
  says: the signed transfer-from recovers its signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signed-check
  source: '0xbba5e06d00c64637b2adc035b4d534273fe24d26'
  file: src/modules/GatewayFunding.sol
  line: 208
  has: if (signer != from) revert IGateway.InvalidSignedTransferSignature();
  says: the recovered signer must equal the from address named in the entry
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signed-pull
  source: '0xbba5e06d00c64637b2adc035b4d534273fe24d26'
  file: src/modules/GatewayFunding.sol
  line: 211
  has: IERC20(token).safeTransferFrom(from, to, amount);
  says: after the check, the Gateway pulls the tokens from from to the executor
  for:
  - what
- id: signed-used
  source: '0xbba5e06d00c64637b2adc035b4d534273fe24d26'
  file: src/modules/GatewayFunding.sol
  lines:
  - 201
  - 210
  has: $.signedTransferAuthUsed[structHash] = true;
  says: each signed transfer-from authorization is marked used before the pull
  for:
  - notes
- id: direct-pull
  source: '0xbba5e06d00c64637b2adc035b4d534273fe24d26'
  file: src/modules/GatewayFunding.sol
  lines:
  - 109
  - 112
  has: IERC20(token).safeTransferFrom(msg.sender, to, amount);
  says: a direct transfer-from entry pulls the caller's own tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover
  source: '0xbba5e06d00c64637b2adc035b4d534273fe24d26'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover gets the signer from the ecrecover precompile
  for:
  - what
- id: ecrecover-zero
  source: '0xbba5e06d00c64637b2adc035b4d534273fe24d26'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 151
  has: if (signer == address(0)) {
  says: a recovery that returns no address is treated as an invalid signature
  for:
  - what
- id: recover-reverts
  source: '0xbba5e06d00c64637b2adc035b4d534273fe24d26'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 169
  - 174
  has: revert ECDSAInvalidSignature();
  says: ECDSA.recover reverts when the recovery yields no address
  for:
  - what
- id: no-1271
  selector: '0xbba5e06d00c64637b2adc035b4d534273fe24d26'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 function
  for:
  - notes
- id: no-1271-legacy
  selector: '0xbba5e06d00c64637b2adc035b4d534273fe24d26'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation has no legacy ERC-1271 function
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: signed-call
  call: '0x2a109de020f4c0f2acfc505429b3801f44b7ab34'
  fn: execute(bytes32,((uint256,bytes32,bytes32,bytes),bytes32[],bytes),(uint256,bytes)[])()
  args:
  - '0x99c784b1ec5f53a7bd12b0603726a4f881e73962a89d4633ba9f4c8993aa69c8'
  - - - 1
      - '0x0000000000000000000000000000000000000000000000000000000000000000'
      - '0x000000000000000000000000000000000000000000000000000000000000dead'
      - 0x
    - []
    - 0x
  - - - 7
      - '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000007735940000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000004189b73f0761a4891e481cb385898387d53a3d28d73907cd47a84ea47cb97affc142e2174c71b1f83a85470f70b0fcdaf3bbc65a3bd24ee3612b48928d6d5146cd1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000bEEF'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0x2448bee2c31fccd4e40469904d6c0f6fa0b541bd7e4f62c9554b7580a874792e': '0x00000000000000000000000000000000000000000000000000000000000186a0'
        '0xeb35ce69dac369569766750c46250ad862968c4d11ec4c70b7d6a11935ab33ec': '0x00000000000000000000000000000000000000000000000000000000000186a0'
    '0x000000000000000000000000000000000000dead':
      code: '0x60006000f3'
  is: 0x
  says: with a stubbed executor and WETH balance and allowance, a relayer's signed transfer-from entry succeeds
  for:
  - what
- id: direct-call
  call: '0x2a109de020f4c0f2acfc505429b3801f44b7ab34'
  fn: execute(bytes32,((uint256,bytes32,bytes32,bytes),bytes32[],bytes),(uint256,bytes)[])()
  args:
  - '0x99c784b1ec5f53a7bd12b0603726a4f881e73962a89d4633ba9f4c8993aa69c8'
  - - - 1
      - '0x0000000000000000000000000000000000000000000000000000000000000000'
      - '0x000000000000000000000000000000000000000000000000000000000000dead'
      - 0x
    - []
    - 0x
  - - - 1
      - '0x000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000003e8'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0x2448bee2c31fccd4e40469904d6c0f6fa0b541bd7e4f62c9554b7580a874792e': '0x00000000000000000000000000000000000000000000000000000000000186a0'
        '0xeb35ce69dac369569766750c46250ad862968c4d11ec4c70b7d6a11935ab33ec': '0x00000000000000000000000000000000000000000000000000000000000186a0'
    '0x000000000000000000000000000000000000dead':
      code: '0x60006000f3'
  is: 0x
  says: with the same stub and WETH balance, the test account's direct transfer-from entry succeeds with no signature
  for:
  - what
- id: signed-wrong
  call: '0x2a109de020f4c0f2acfc505429b3801f44b7ab34'
  fn: execute(bytes32,((uint256,bytes32,bytes32,bytes),bytes32[],bytes),(uint256,bytes)[])()
  args:
  - '0x99c784b1ec5f53a7bd12b0603726a4f881e73962a89d4633ba9f4c8993aa69c8'
  - - - 1
      - '0x0000000000000000000000000000000000000000000000000000000000000000'
      - '0x000000000000000000000000000000000000000000000000000000000000dead'
      - 0x
    - []
    - 0x
  - - - 7
      - '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000007735940000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000413aa300c179c9f96e35cedae61e50656e81992a8bafccbc5d60774ff587097d2174c9fff790ecf8aa241932a71ac9d358c0412b074f5806dce8010ccd92cf11011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000bEEF'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0x2448bee2c31fccd4e40469904d6c0f6fa0b541bd7e4f62c9554b7580a874792e': '0x00000000000000000000000000000000000000000000000000000000000186a0'
        '0xeb35ce69dac369569766750c46250ad862968c4d11ec4c70b7d6a11935ab33ec': '0x00000000000000000000000000000000000000000000000000000000000186a0'
    '0x000000000000000000000000000000000000dead':
      code: '0x60006000f3'
  reverts_with: '0x97965ff6'
  says: a signed entry whose signer is not the named from reverts with InvalidSignedTransferSignature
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
- who: r-2a109de0, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Gateway proxy at 0x2a109de020f4c0f2acfc505429b3801f44b7ab34: 141-byte UUPS proxy to implementation
    0xbba5e06d00c64637b2adc035b4d534273fe24d26, initialized with owner 0x9a8f92a830a5cb89a3816e3d267cb7791c16b04d.
    Its type 7 funding path (_pullSignedTransferFrom, GatewayFunding.sol lines 191-212) recovers an EIP-712 authorization
    with ECDSA.recover and requires the signer to equal from, then pulls tokens from from to the executor; type
    1 instead calls safeTransferFrom(msg.sender, to, amount) with no signature. No ERC-1271 selector exists. A valid
    signed entry succeeds at the block, a direct entry from the caller succeeds, and a wrong signer reverts. LOW
    -> INFORMATIONAL PQ-19, liveness: a user whose account takes real code loses only the signed path, while an
    EIP-7702 delegation keeps working and the direct call stays open. The proxy holds no ETH; upgrade is onlyOwner.
    Project across-protocol is named in the verified source. The refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: the type 7 path recovers an EIP-712 signer with ECDSA and requires it to equal from, type 1 pulls from msg.sender directly, no ERC-1271 selector exists, and proxy/owner state matches the node."
  claims: "7cd2500e8f08d75f98532ccf53bcaf7973932ee7fb77ad5286fe487aa27eb676"
related: []
---

## What happens

The Gateway executes steps. Anyone can pull a user's tokens to the executor on the user's ECDSA-signed transfer-from authorization; the user can call execute directly with a transfer-from entry. Users whose accounts take real code lose only this signed path; an EIP-7702 delegation keeps working.

## Evidence

- [The verified source](https://etherscan.io/address/0xbba5e06d00c64637b2adc035b4d534273fe24d26#code) recovers the signer of a signed transfer-from entry with ECDSA and requires it to be the named from.
- [The same source](https://etherscan.io/address/0xbba5e06d00c64637b2adc035b4d534273fe24d26#code) pulls from the caller in a direct transfer-from entry, so a user can fund a step with no signature.
- [The proxy](https://etherscan.io/address/0x2a109de020f4c0f2acfc505429b3801f44b7ab34#code) runs the Gateway code at 0xbba5e06d00c64637b2adc035b4d534273fe24d26 and is initialized with an owner.

## Reviewer notes

### Mechanism

A 141-byte UUPS proxy whose implementation slot names 0xbba5e06d00c64637b2adc035b4d534273fe24d26 (Gateway). execute (Gateway.sol lines 34-64) is external payable with no access control: it checks the chain id, verifies the caller-supplied path against the step Merkle root (lines 42-46), and calls _pullFunding(stepId, funding[i], executor) for each funding entry (lines 50-53). Type 7 goes to _pullSignedTransferFrom (GatewayFunding.sol lines 98-99, 191-212): it decodes (from, token, amount, deadline, signature), checks the deadline and used hash, hashes (from, token, amount, deadline, stepId) under EIP-712, recovers the signer with ECDSA.recover (line 207), requires signer == from (line 208), marks it used and calls safeTransferFrom(from, to, amount) (line 211). ECDSA.recover calls ecrecover (ECDSA.sol line 148) and reverts on address(0) (lines 149-151); under EIP-8151 ecrecover returns nothing for an account with real code, so the signed entry fails for that from; an EIP-7702 delegation still recovers. Type 1 calls _pullTransferFrom (lines 85-86, 109-112), safeTransferFrom(msg.sender, to, amount): the caller funds the same executor directly. The owner 0x9a8f92a830a5cb89a3816e3d267cb7791c16b04d, an EOA, can upgrade via _authorizeUpgrade.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: Not a stored or fixed signer: the signer is compared with the from address named in the entry (signed-recover, signed-check).
- Ruled out: Not an exit that needs the signature: type 1 pulls from msg.sender with no signature (type1, direct-pull, direct-call).
- Ruled out: No ERC-1271 path: the signed path calls ECDSA.recover only; neither ERC-1271 selector is in the implementation (signed-recover, no-1271, no-1271-legacy).
- Ruled out: No fixed gas limit: ECDSA.recover calls the ecrecover builtin, which forwards all gas; the dossier lists no replay (ecrecover).
- Ruled out: The signed path is live: execute has no pause or access check; a relayer's signed entry succeeds and a wrong signer reverts (execute-fn, signed-call, signed-wrong).
- Ruled out: Other funding types check signatures in the token, Permit2 or the funder (other-dispatch).
- Ruled out: No fault usable today: a valid signature from the named from is required and marked used; a wrong signer reverts (signed-check, signed-used, signed-wrong).
- Ruled out: The owner 0x9a8f92a830a5cb89a3816e3d267cb7791c16b04d is a live EOA without code and can upgrade via _authorizeUpgrade (owner, owner-code, owner-nonce, authorize-upgrade).
- Ruled out: The row's family has 2 addresses; this card covers this proxy alone (impl, proxy-code).
- Ruled out: Re-rated from the study's LOW to INFORMATIONAL: a notice, with nothing locked (eip, direct-pull).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
