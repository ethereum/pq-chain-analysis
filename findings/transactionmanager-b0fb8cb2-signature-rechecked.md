---
id: transactionmanager-b0fb8cb2-signature-rechecked
format: 2
title: Connext router claims fail if a user's account takes real code mid-transfer
status: candidate
severity: HIGH
justification: "A router that paid the user loses its claim; a live owner can upgrade, but the router loses the funds without it."
category: voided-by-migration
pattern: PQ-15
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb0fb8cb274e68d04f590afe96c08a6892906a0cb'
  name: TransactionManager
  project: connext
  code: bytecode
  code_url: https://etherscan.io/address/0xb0fb8cb274e68d04f590afe96c08a6892906a0cb#code
  proxy_of: '0x7948758f3a72fd79cbdc25324a1a2c2af835b64d'
  copies: 1
  upgradeable: 'yes'
  admin: '0x55f28f10f0c734e5fb5e15cdb5628ea2391b90eb'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-loss
action: Upgrade the implementation to check ERC-1271 signatures as well as ECDSA before a user moves to real code.
evidence_level: bytecode
checks:
- id: fulfill-fn
  selector: '0x7948758f3a72fd79cbdc25324a1a2c2af835b64d'
  fn: fulfill((address,address,address,address,address,address,address,bytes32,bytes32,uint256,uint256,uint256,uint256,uint256),uint256,bytes,bytes)
  says: the implementation has fulfill
  for:
  - what
- id: impl-ecrecover
  bytecode: '0x7948758f3a72fd79cbdc25324a1a2c2af835b64d'
  has: 60019060a0016020604051602081039080840390855afa
  says: the implementation's recovery staticcall uses the ecrecover precompile with all remaining gas
  for:
  - what
- id: sig-src
  source: '0x59d07ba461bf4d2d27aec142b172303ad731157e'
  file: contracts/TransactionManager.sol
  line: 2596
  has: require(recoverSignature(txData.transactionId, relayerFee, "fulfill", signature) == txData.user, "#F:022");
  says: the verified previous implementation requires the recovered signer to equal txData.user
  for:
  - action
  - evidence-1
  - what
- id: recover-src
  source: '0x59d07ba461bf4d2d27aec142b172303ad731157e'
  file: contracts/TransactionManager.sol
  lines:
  - 2892
  - 2907
  has: return ECDSAUpgradeable.recover(ECDSAUpgradeable.toEthSignedMessageHash(keccak256(abi.encode(payload))),
    signature);
  says: recoverSignature recovers with ECDSA over the Ethereum Signed Message hash of the payload
  for:
  - evidence-1
- id: sending-src
  source: '0x59d07ba461bf4d2d27aec142b172303ad731157e'
  file: contracts/TransactionManager.sol
  lines:
  - 2609
  - 2619
  has: routerBalances[txData.router][txData.sendingAssetId] += txData.amount;
  says: on the sending chain only the router may call and the user's deposit is credited to routerBalances
  for:
  - evidence-1
  - justification
  - what
- id: receiving-src
  source: '0x59d07ba461bf4d2d27aec142b172303ad731157e'
  file: contracts/TransactionManager.sol
  lines:
  - 2641
  - 2645
  has: LibAsset.transferAsset(txData.receivingAssetId, payable(txData.receivingAddress), toSend);
  says: on the receiving chain fulfill transfers the amount less the relayer fee to the receiving address
  for:
  - justification
  - what
- id: cancel-src
  source: '0x59d07ba461bf4d2d27aec142b172303ad731157e'
  file: contracts/TransactionManager.sol
  lines:
  - 2724
  - 2758
  has: LibAsset.transferAsset(txData.sendingAssetId, payable(txData.sendingChainFallback), toRefund);
  says: after expiry cancel sends the sending-chain deposit to the sendingChainFallback
  for:
  - evidence-3
  - justification
  - what
- id: sig-ok
  call: '0xb0fb8cb274e68d04f590afe96c08a6892906a0cb'
  data: '0x2893a6120000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000003820a95f5f9987c0c5dbd64f24c057027b9fd10e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000000000000000000000000000000000000000000000c5d2460186f7233c927e7db2dcc703c0e500b653ca82273b7bfad8045d85a4701111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000380000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000022000000000000000000000000000000000000000000000000000000000000002a0000000000000000000000000000000000000000000000000000000000000004160369d1e6607f5959f9d63bd8a46b24a225bd7e846b8b60e42c096714ea0d7033f50b197b3723460f163081c1661dc16c40725c6b47547b638c4d77f747b76fb1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3820a95f5f9987c0c5dbd64f24c057027b9fd10e'
  override:
    '0xb0fb8cb274e68d04f590afe96c08a6892906a0cb':
      stateDiff:
        '0xc7f1f31d2c9e39ea152a6d74ee6c89e55ecd188fe85053530dd2b2f84a82bd7c': '0xef370a67024833bfe5585f6ec16699eddfe18c64967f51375e18deb954d286cc'
  is: '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000003820a95f5f9987c0c5dbd64f24c057027b9fd10e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000000000000000000000000000000000000000000000c5d2460186f7233c927e7db2dcc703c0e500b653ca82273b7bfad8045d85a4701111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000380000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000001'
  says: with the user's signature, fulfill succeeds on a sending-chain transfer and credits the router without paying
    out ETH
  for:
  - what
- id: sig-bad
  call: '0xb0fb8cb274e68d04f590afe96c08a6892906a0cb'
  data: '0x2893a6120000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000003820a95f5f9987c0c5dbd64f24c057027b9fd10e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000000000000000000000000000000000000000000000c5d2460186f7233c927e7db2dcc703c0e500b653ca82273b7bfad8045d85a4701111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000380000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000022000000000000000000000000000000000000000000000000000000000000002a0000000000000000000000000000000000000000000000000000000000000004171302b0d2ebe3c6021f40fa16f3c238a01a5e60a61320f283c057c1ff6473f402161b907503fecc3189940b7467915ee3a4d6812bb7496c553264919de8701c51b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3820a95f5f9987c0c5dbd64f24c057027b9fd10e'
  override:
    '0xb0fb8cb274e68d04f590afe96c08a6892906a0cb':
      stateDiff:
        '0xc7f1f31d2c9e39ea152a6d74ee6c89e55ecd188fe85053530dd2b2f84a82bd7c': '0xef370a67024833bfe5585f6ec16699eddfe18c64967f51375e18deb954d286cc'
  reverts_with: '#F:022'
  says: 'a signature that recovers to another address reverts with #F:022'
  for:
  - what
- id: router-only
  call: '0xb0fb8cb274e68d04f590afe96c08a6892906a0cb'
  data: '0x2893a6120000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000003820a95f5f9987c0c5dbd64f24c057027b9fd10e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000000000000000000000000000000000000000000000c5d2460186f7233c927e7db2dcc703c0e500b653ca82273b7bfad8045d85a4701111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000380000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000022000000000000000000000000000000000000000000000000000000000000002a0000000000000000000000000000000000000000000000000000000000000004160369d1e6607f5959f9d63bd8a46b24a225bd7e846b8b60e42c096714ea0d7033f50b197b3723460f163081c1661dc16c40725c6b47547b638c4d77f747b76fb1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  override:
    '0xb0fb8cb274e68d04f590afe96c08a6892906a0cb':
      stateDiff:
        '0xc7f1f31d2c9e39ea152a6d74ee6c89e55ecd188fe85053530dd2b2f84a82bd7c': '0xef370a67024833bfe5585f6ec16699eddfe18c64967f51375e18deb954d286cc'
  reverts_with: '#F:016'
  says: 'on the sending chain a caller other than the router reverts with #F:016'
  for:
  - what
- id: recv-pay
  call: '0xb0fb8cb274e68d04f590afe96c08a6892906a0cb'
  data: '0x2893a6120000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000003820a95f5f9987c0c5dbd64f24c057027b9fd10e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000000000000000000000000000000000000000000000c5d2460186f7233c927e7db2dcc703c0e500b653ca82273b7bfad8045d85a4702222222222222222222222222222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000003800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000022000000000000000000000000000000000000000000000000000000000000002a00000000000000000000000000000000000000000000000000000000000000041ee1189eef5cb665ff86ad44b4ee181ea57d4ac7085c7b98a822473fccee88ef178bfefbd3348e70ebe9b4e677578817269535542c11c08c21688bc0f25c648511c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3820a95f5f9987c0c5dbd64f24c057027b9fd10e'
  override:
    '0xb0fb8cb274e68d04f590afe96c08a6892906a0cb':
      stateDiff:
        '0xd85c723f5499f9cb67b102b945802f6fbdff1d71f29df1196030142669dfa4e0': '0xef370a67024833bfe5585f6ec16699eddfe18c64967f51375e18deb954d286cc'
  reverts_with: '#TE:028'
  says: 'with sendingChainId 56, fulfill tries to pay the receiving address and reverts #TE:028 because the contract
    holds no ETH'
  for:
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb0fb8cb274e68d04f590afe96c08a6892906a0cb'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - what
- id: chain-id
  call: '0xb0fb8cb274e68d04f590afe96c08a6892906a0cb'
  fn: chainId()(uint256)
  is: '1'
  says: the contract's chainId is 1
  for:
  - what
- id: owner
  call: '0xb0fb8cb274e68d04f590afe96c08a6892906a0cb'
  fn: owner()(address)
  is: '0x55f28f10f0c734e5fb5e15cdb5628ea2391b90eb'
  says: the owner at the block is 0x55f28f10f0c734e5fb5e15cdb5628ea2391b90eb
  for:
  - justification
- id: owner-live
  nonce: '0x55f28f10f0c734e5fb5e15cdb5628ea2391b90eb'
  says: the owner account has nonce 223 at the block
  is: 223
  for:
  - justification
- id: upgrade-owner
  call: '0xb0fb8cb274e68d04f590afe96c08a6892906a0cb'
  fn: upgradeTo(address)()
  args:
  - '0x7948758f3a72fd79cbdc25324a1a2c2af835b64d'
  from: '0x55f28f10f0c734e5fb5e15cdb5628ea2391b90eb'
  is: 0x
  says: the owner can call upgradeTo on the contract
  for:
  - action
  - justification
- id: upgrade-other
  call: '0xb0fb8cb274e68d04f590afe96c08a6892906a0cb'
  fn: upgradeTo(address)()
  args:
  - '0x7948758f3a72fd79cbdc25324a1a2c2af835b64d'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '#OO:029'
  says: another account cannot call upgradeTo (#OO:029)
  for:
  - action
  - justification
- id: no-1271
  bytecode: '0x7948758f3a72fd79cbdc25324a1a2c2af835b64d'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - action
- id: prev-impl
  storage: '0xb0fb8cb274e68d04f590afe96c08a6892906a0cb'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x59d07ba461bf4d2d27aec142b172303ad731157e'
  at: 13292979
  says: at block 13,292,979 the EIP-1967 implementation slot held 0x59d07ba4
  for:
  - evidence-1
- id: tx-real
  tx: '0x8399eb92307c24f30095bfaad7eb476ce0c74cc3bba56ce84029295374778278'
  to: '0xb0fb8cb274e68d04f590afe96c08a6892906a0cb'
  ok: true
  says: a fulfill transaction succeeded at this address at block 13,292,979
  for:
  - evidence-2
  - what
- id: team
  source: '0x59d07ba461bf4d2d27aec142b172303ad731157e'
  file: contracts/TransactionManager.sol
  line: 2139
  has: '@author Connext <support@connext.network>'
  says: the verified previous implementation names Connext as its author
  for:
  - project
- id: name-src
  source: '0x59d07ba461bf4d2d27aec142b172303ad731157e'
  file: contracts/TransactionManager.sol
  lines:
  - 2138
  - 2139
  has: '@title TransactionManager'
  says: the verified previous implementation names the contract TransactionManager
  for:
  - name
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns no address when the recovered account has real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: paused
  call: '0xb0fb8cb274e68d04f590afe96c08a6892906a0cb'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b0fb8cb2, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-171, the reader who settled the row
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: kept: Connext TransactionManager proxy 0xb0fb8cb2 (current implementation 0x7948..., verified previous
    implementation 0x59d07ba4 whose fulfill code the current one repeats): a router is credited on the sending chain
    only when the user''s ECDSA signature recovers to the user, after the router paid the user on the receiving
    chain; under EIP-8151 a user''s account with real code stops recovering, the claim reverts, and the router loses
    its own liquidity while cancel returns the deposit to the fallback. LOW PQ-15, funds-loss: the owner 0x55f2...
    is a live EOA (nonce 223) that can upgrade (upgradeTo succeeds from it, reverts from another account). Open
    question on 90-day activity keeps the card a candidate (bytecode). Refuter agreed.'
- who: "reader-171"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fulfill re-checks the user's ECDSA signature on the sending chain after the router paid on the receiving chain; the check, the router-only credit, cancel's fallback refund, the live owner upgrade and the unpaused state are all confirmed at the block."
  claims: "e70e0dc1025d525090fef45b377379d4ae07c8101fad51cdb4721220ad008a6a"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "2a18895303e188488cdfbc095acbad557684ef93949bae7e350eb9763412ee75"
related: []
---

## What happens

A router is credited when the user's ECDSA signature recovers to the user. The router pays the user on the receiving chain, then claims the deposit. Under EIP-8151 an account with real code no longer recovers (an EIP-7702 delegation still does), so the claim reverts and the router loses its funds.

## Evidence

- The verified previous [fulfill](https://etherscan.io/address/0x59d07ba461bf4d2d27aec142b172303ad731157e#code) requires the recovered signer to equal the user before crediting the router.
- [A fulfill transaction](https://etherscan.io/tx/0x8399eb92307c24f30095bfaad7eb476ce0c74cc3bba56ce84029295374778278) succeeded at this address at block 13,292,979.
- [cancel](https://etherscan.io/address/0x59d07ba461bf4d2d27aec142b172303ad731157e#code) returns the sending-chain deposit to the user's fallback.

## Reviewer notes

### Mechanism

Implementation 0x7948758f3a72fd79cbdc25324a1a2c2af835b64d is unverified; its fulfill body matches the verified previous implementation 0x59d07ba461bf4d2d27aec142b172303ad731157e (the EIP-1967 slot at block 13,292,979), with the sync selector added. fulfill (TransactionManager.sol 2575-2668) checks variant data (2586), expiry (2590), prepared block (2593), then requires recoverSignature(txData.transactionId, relayerFee, "fulfill", signature) == txData.user (2596). recoverSignature (2892-2907) recovers with ECDSA over the eth-signed keccak256(abi.encode(SignedData{transactionId, relayerFee, functionIdentifier})). On the sending chain (sendingChainId == chainId, 2609) only txData.router may call (2616) and routerBalances[router][sendingAssetId] += amount (2619); the signature check runs before the branch. On the receiving chain the same signature pays the receiving address amount - relayerFee (2621-2645). The router pays the user on the receiving chain, then claims on the sending chain with the same signature. Under EIP-8151, ecrecover returns no address once the user's account has real code, so the sending-chain fulfill reverts at #F:022 and the router is not credited; cancel (2724-2758) sends the deposit to sendingChainFallback. The owner can upgrade: owner() is 0x55f28f10f0c734e5fb5e15cdb5628ea2391b90eb (nonce 223), upgradeTo from the owner succeeds and from another account reverts #OO:029, and _authorizeUpgrade is onlyOwner (2228).

Rated HIGH (R4, the owner, 2026-12-25): the router loses its funds without the update.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: the implementation has no 0x1626ba7e selector.
- Ruled out: A fixed gas amount: the ecrecover staticcall forwards all gas (GAS then STATICCALL).
- Ruled out: A stored or fixed signer key: the recovered address is compared with txData.user.
- Ruled out: A same-call use: the router pays on the receiving chain, then re-checks the signature on the sending chain in a later transaction.
- Ruled out: An alternate claim path: the signature check runs before the router-only check and the credit; another caller reverts #F:016, another key #F:022.
- Ruled out: No update path: the owner can call upgradeTo (owner succeeds; another account reverts #OO:029), _authorizeUpgrade is onlyOwner, and the owner is live (nonce 223).
- Ruled out: Paused or dormant: paused() is false; a fulfill transaction succeeded at block 13,292,979; recent activity was not read.

### Questions

- Does this contract have calls in the 90 days before the block? A fulfill transaction succeeded at block 13,292,979; a log read is needed to say whether it is dormant.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: re-rated LOW to HIGH (R4, the owner, 2026-12-25): the router loses its funds without the update.

