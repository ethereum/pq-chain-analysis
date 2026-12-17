# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Holders' signed claim path stops if the fixed signer takes real code

Contract: unnamed 0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411#code)

Why this severity: Works until the signer's account takes real code; the signed claim then fails for good, while direct claims still work.

What happens: This clone pays holders of two NFT collections their accrued rewards. Its signed claim needs the stored signer's ECDSA signature, which cannot be replaced here. If the signer's account takes real code, the signed path stops; an EIP-7702 delegation still signs, and holders can still claim directly.

What the team can do: Keep the signer account 0x240a…948d free of real code (an EIP-7702 delegation is fine), or deploy a new clone with a new signer first.

Evidence:
- [The code](https://etherscan.io/address/0x88a2259d5a1b21db47f2f3998870a2eb4d51cd60#code) recovers the signed claim with ecrecover, forwarding all gas, and compares the result with the stored signer.
- [This clone](https://etherscan.io/address/0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411#readContract) is initialized with signer 0x240a…948d, and initialize now reverts Already initialized.
- [The clone](https://etherscan.io/address/0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411#readContract) holds no ETH; claim() without a signature reverts Nothing to claim.

# Sentences of What happens

- what-1: This clone pays holders of two NFT collections their accrued rewards.  (checks: collection, bugs-collection, collection-name, bugs-name, direct-claim, signed-claim)
- what-2: Its signed claim needs the stored signer's ECDSA signature, which cannot be replaced here.  (checks: ecdsa-call, compare, signer, slot9, init-closed, init-store, proxy-target)
- what-3: If the signer's account takes real code, the signed path stops; an EIP-7702 delegation still signs, and holders can still claim directly.  (checks: ecdsa-call, compare, no-1271, no-1271-legacy, signer-code, direct-claim)

# Other parts and their checks

- evidence-1: checks ecdsa-call, compare, signer, slot9
- evidence-2: checks initialized, signer, init-closed
- evidence-3: checks eth-balance, direct-claim
- justification: checks ecdsa-call, compare, init-closed, direct-claim, signer-code
- action: checks signer, signer-code, init-closed
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] proxy-code: the address holds 45-byte minimal clone code
    {"code": "0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411", "is": "contract", "bytes": 45}
    found: contract, 45 bytes
- [ok] proxy-target: the clone's code is the standard EIP-1167 form delegating to the implementation
    {"bytecode": "0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411", "has": "363d3d373d3d3d363d7388a2259d5a1b21db47f2f3998870a2eb4d51cd605af43d82803e903d91602b57fd5bf3"}
    found: present in 45 bytes
- [ok] impl-code: the implementation holds 9,350 bytes of unverified code
    {"code": "0x88a2259d5a1b21db47f2f3998870a2eb4d51cd60", "is": "contract", "bytes": 9350}
    found: contract, 9,350 bytes
- [ok] ecdsa-call: the code calls the ecrecover precompile (address 1) forwarding all remaining gas
    {"bytecode": "0x88a2259d5a1b21db47f2f3998870a2eb4d51cd60", "has": "60015afa"}
    found: present in 9,350 bytes
- [ok] compare: the recovered address is compared with the address in slot 9 and the call jumps to a revert when they differ
    {"bytecode": "0x88a2259d5a1b21db47f2f3998870a2eb4d51cd60", "has": "6009546001600160a01b03908116911603610fff57"}
    found: present in 9,350 bytes
- [ok] invalid-proof: the revert the comparison jumps to carries the reason Invalid proof
    {"bytecode": "0x88a2259d5a1b21db47f2f3998870a2eb4d51cd60", "has": "6c24b73b30b634b210383937b7b360991b"}
    found: present in 9,350 bytes
- [ok] no-1271: the code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0x88a2259d5a1b21db47f2f3998870a2eb4d51cd60", "has": "1626ba7e", "absent": true}
    found: absent in 9,350 bytes
- [ok] no-1271-legacy: the code holds no legacy isValidSignature selector
    {"bytecode": "0x88a2259d5a1b21db47f2f3998870a2eb4d51cd60", "has": "20c13b0b", "absent": true}
    found: absent in 9,350 bytes
- [ok] init-store: the code contains the PUSH1 0x09 SSTORE that writes the signer slot
    {"bytecode": "0x88a2259d5a1b21db47f2f3998870a2eb4d51cd60", "has": "600955"}
    found: present in 9,350 bytes
- [ok] initialized: the clone is initialized
    {"call": "0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411", "fn": "initialized()(bool)", "is": true}
    found: True
- [ok] signer: the stored signer is 0x240acf16
    {"call": "0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411", "fn": "authorizedSigner()(address)", "is": "0x240acf16b5401e2edb543b798aca6bc3041b948d"}
    found: 0x240acf16b5401e2edb543b798aca6bc3041b948d
- [ok] slot9: slot 9, which the comparison reads, holds the signer
    {"storage": "0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411", "slot": "0x9", "is": "0x000000000000000000000000240acf16b5401e2edb543b798aca6bc3041b948d"}
    found: 0x000000000000000000000000240acf16b5401e2edb543b798aca6bc3041b948d
- [ok] init-closed: initialize, the only function that writes the signer, can no longer run
    {"call": "0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411", "data": "0xb2d4557f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "reverts_with": "Already initialized"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Already initialized', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200)
- [ok] signer-code: the signer is an account with an EIP-7702 delegation, not real code, so it still signs under the change
    {"code": "0x240acf16b5401e2edb543b798aca6bc3041b948d", "is": "delegation", "target": "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"}
    found: delegation, 23 bytes, delegated to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b
- [ok] creator: the clone's creator is the same address as the signer
    {"call": "0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411", "fn": "creator()(address)", "is": "0x240acf16b5401e2edb543b798aca6bc3041b948d"}
    found: 0x240acf16b5401e2edb543b798aca6bc3041b948d
- [ok] protocol-recipient: the clone's protocol recipient is the same address as the signer
    {"call": "0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411", "fn": "protocolRecipient()(address)", "is": "0x240acf16b5401e2edb543b798aca6bc3041b948d"}
    found: 0x240acf16b5401e2edb543b798aca6bc3041b948d
- [ok] collection: the clone's first collection is 0x60a187ec
    {"call": "0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411", "fn": "collection()(address)", "is": "0x60a187ecf81d18c12eeea172cc835ed4415d59fd"}
    found: 0x60a187ecf81d18c12eeea172cc835ed4415d59fd
- [ok] bugs-collection: the clone's second collection is 0xa870d18a
    {"call": "0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411", "fn": "bugsCollection()(address)", "is": "0xa870d18adc75632a9d01abdf034bbcc1d2e4cd04"}
    found: 0xa870d18adc75632a9d01abdf034bbcc1d2e4cd04
- [ok] collection-name: the first collection is named Divit Test Collection
    {"call": "0x60a187ecf81d18c12eeea172cc835ed4415d59fd", "fn": "name()(string)", "is": "Divit Test Collection"}
    found: Divit Test Collection
- [ok] bugs-name: the second collection is named UnVault Bugs
    {"call": "0xa870d18adc75632a9d01abdf034bbcc1d2e4cd04", "fn": "name()(string)", "is": "UnVault Bugs"}
    found: UnVault Bugs
- [ok] collection-supply: the first collection has total supply 0 at the block
    {"call": "0x60a187ecf81d18c12eeea172cc835ed4415d59fd", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] bugs-supply: the second collection has total supply 0 at the block
    {"call": "0xa870d18adc75632a9d01abdf034bbcc1d2e4cd04", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] eth-balance: the clone holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411"], "is": 0}
    found: 0
- [ok] pool-balance: poolBalance is 0 at the block
    {"call": "0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411", "fn": "poolBalance()(uint256)", "is": 0}
    found: 0
- [ok] total-claimed: totalClaimed is 0 at the block
    {"call": "0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411", "fn": "totalClaimed()(uint256)", "is": 0}
    found: 0
- [ok] claim-period: claimPeriod is 0 at the block
    {"call": "0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411", "fn": "claimPeriod()(uint256)", "is": 0}
    found: 0
- [ok] direct-claim: claim() without a signature reaches its payout check and reverts Nothing to claim for a caller with no rewards
    {"call": "0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411", "data": "0x4e71d92d", "from": "0x000000000000000000000000000000000000dead", "reverts_with": "Nothing to claim"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Nothing to claim', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000)
- [ok] signed-claim: claimWithProof with a well-formed signature that does not recover to the stored signer reverts Invalid proof
    {"call": "0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411", "data": "0xcecd96be00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000", "from": "0x000000000000000000000000000000000000dead", "reverts_with": "Invalid proof"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Invalid proof', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000)
