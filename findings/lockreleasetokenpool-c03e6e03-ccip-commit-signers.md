---
id: lockreleasetokenpool-c03e6e03-ccip-commit-signers
format: 2
title: "Forged CCIP signatures could release Tasos Test 6 Shares SHA once a chain opens"
status: confirmed
severity: MEDIUM
justification: "Forged CCIP signatures release tokens once a chain is open; the wallet it was offered to can change its router."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xc03e6e0388f3bd488d0443cddc00fbb7c96c42f2"
  name: "LockReleaseTokenPool"
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc03e6e0388f3bd488d0443cddc00fbb7c96c42f2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xfeca461e385c8fd2db5407d711519b033b3553b5"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Accept the ownership of the pool now, then point it at a router whose off-ramps check post-quantum signatures, once one exists."
evidence_level: executed
checks:
- id: "router"
  call: "0xc03e6e0388f3bd488d0443cddc00fbb7c96c42f2"
  data: "0x7437ff9f"
  is: "0x00000000000000000000000080226fc0ee2b096224eeac085bb9a8cba1146f7d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "the pool trusts the CCIP router at 0x80226fc0"
  for: [what, evidence-1, notes]
- id: "ramp"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["15971525489660198786", "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"]
  is: true
  says: "the router lists off-ramp 0x26d3681d for Base, a chain this pool does not serve"
  for: [what, evidence-1, notes]
- id: "recover"
  source: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  file: "src/v0.8/ccip/ocr/MultiOCR3Base.sol"
  line: 318
  has: "address signer = ecrecover(hashedReport, uint8(rawVs[i]) + 27, rs[i], ss[i]);"
  says: "that off-ramp recovers each commit signature with ECDSA"
  for: [what, evidence-1, notes, justification]
- id: "quorum"
  source: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  file: "src/v0.8/ccip/ocr/MultiOCR3Base.sol"
  line: 288
  has: "if (rs.length != configInfo.F + 1) revert WrongNumberOfSignatures();"
  says: "a report carries exactly F+1 signatures; the next read gives F = 5"
  for: [what, evidence-1, notes]
- id: "config"
  call: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  data: "0xc673e5840000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000a4629e22851b5fc99f512c204ca08926586e4596b20309d2044cc6caab70b00000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000002e000000000000000000000000000000000000000000000000000000000000000100000000000000000000000008c8167acfa0dc624e88054f5f4f92853ff0300cb000000000000000000000000d33e2ea7f20e734617db6261105fb392dfe5e3ef0000000000000000000000008c027d245d800f9887adb0a0bf23fb0816fc3d83000000000000000000000000376038c76d067eae5cefa1042dd7fd382f9ebc61000000000000000000000000d7956c40e387ea45a0b28df568353436e869b4a7000000000000000000000000c3cfa4ff2a4b4fe39cf7ffdcdd44584ce57d244b0000000000000000000000000fab8d0907d1349bb9e21af4c42bdfb52ca03ce00000000000000000000000002d2251fac6871df405450337e327683822bafc5200000000000000000000000021e0fd5bc82a8760abfb9faa3ceedc5e7a77b6bf0000000000000000000000007502128af7a58e9906696ea6b60434f75d0026e00000000000000000000000000de127a00242d8b7b477df58656ffbb12783546800000000000000000000000064ef6a50875b1d9824e8e51ec1cad93c559e8e260000000000000000000000001e78d24845a94dd27cc2c746fc920a3958eca29f0000000000000000000000006ec3b0c8604043f78f8fc425a5ca47fcf4b3404d000000000000000000000000a761c71063cbdd6bce3d83b6da19bbac10aa23f7000000000000000000000000c4940a913488e924820a66dabcd0cf33830b8c1d0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000ccad6836e9e3c05f737573c4a4ca8b311a684df2000000000000000000000000be004180112433deb2f9ccb3ed17920bd13ca2ba000000000000000000000000802d353c5d8b1865f73f6669e48e7c4b752853eb000000000000000000000000ceeb4c3b08a10b4ee3dbb83996c14454d425e37f00000000000000000000000019d5d543878ce0163874faf3b5a8f8aa12bea03e00000000000000000000000069a0720c66a1f9c8893b9982ba1578ddf6137546000000000000000000000000564a5b77edc6e66b32f108b9b8df63a4e6b7ab440000000000000000000000006b0f53dadc2ce610b963788f8014ffed1b818fb4000000000000000000000000796dbe6593e339d76ad5d59ad5845951560718490000000000000000000000006d955d32713abaa10c34f27d9f5608bb737119840000000000000000000000000ee05ab47c2d68dbc821d205d876955b2289d9fb0000000000000000000000007ca4321170ede03dacf21cd2d57945226c93839a0000000000000000000000002ed0c5eedc30985feecbaa446fbc80e34742d217000000000000000000000000b0a0a0d9f00813c5e1ccd5f677263c0bc156093f00000000000000000000000066ed924143d3a20382cd70bf73813070fffe7d8c0000000000000000000000001374fe931e49b15e397a15244eb2d3dc86219bd1"
  says: "the commit plugin: F = 5, 16 signers, 16 accounts that may send reports"
  for: [what, evidence-1, notes]
- id: "token"
  call: "0xc03e6e0388f3bd488d0443cddc00fbb7c96c42f2"
  fn: "getToken()(address)"
  is: "0xfa5b91f68ccebdf50f1de1abcfc1d60bb6a9bd1b"
  says: "the token of the pool is 0xfa5b91f6"
  for: [what, whose, notes]
- id: "name"
  call: "0xfa5b91f68ccebdf50f1de1abcfc1d60bb6a9bd1b"
  fn: "name()(string)"
  is: "Tasos Test 6 Shares SHA"
  says: "that token calls itself Tasos Test 6 Shares SHA"
  for: [what, whose, notes]
- id: "registry"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0xfa5b91f68ccebdf50f1de1abcfc1d60bb6a9bd1b"]
  is: "0xc03e6e0388f3bd488d0443cddc00fbb7c96c42f2"
  says: "the CCIP token registry names this pool for the token"
  for: [what, evidence-1, notes]
- id: "held"
  call: "0xfa5b91f68ccebdf50f1de1abcfc1d60bb6a9bd1b"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc03e6e0388f3bd488d0443cddc00fbb7c96c42f2"]
  is: 0
  says: "the pool holds 0 TAS1S"
  for: [what, evidence-2, whose, justification, notes]
- id: "refused"
  call: "0xc03e6e0388f3bd488d0443cddc00fbb7c96c42f2"
  data: "0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000dda641cfe44aff8200000000000000000000000000000000000000000000000000000000c0ffee010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000fa5b91f68ccebdf50f1de1abcfc1d60bb6a9bd1b00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000201111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  reverts_with: "0xa9902c7e000000000000000000000000000000000000000000000000dda641cfe44aff82"
  says: "called by the off-ramp, the release is refused: the pool has no source chain it can take messages from"
  for: [what, evidence-1, evidence-2, justification, whose, notes]
- id: "chains"
  call: "0xc03e6e0388f3bd488d0443cddc00fbb7c96c42f2"
  fn: "getSupportedChains()(uint64[])"
  is: []
  says: "the source chains the pool lists: none"
  for: [what, evidence-2, notes]
- id: "stranger"
  call: "0xc03e6e0388f3bd488d0443cddc00fbb7c96c42f2"
  data: "0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000dda641cfe44aff8200000000000000000000000000000000000000000000000000000000c0ffee010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000fa5b91f68ccebdf50f1de1abcfc1d60bb6a9bd1b00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000201111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0xa9902c7e000000000000000000000000000000000000000000000000dda641cfe44aff82"
  says: "the same call from any other account is refused"
  for: [notes]
- id: "owner"
  call: "0xc03e6e0388f3bd488d0443cddc00fbb7c96c42f2"
  fn: "owner()(address)"
  is: "0xfeca461e385c8fd2db5407d711519b033b3553b5"
  says: "the owner of the pool is 0xfeca461e"
  for: [evidence-3, action, justification, notes]
- id: "contract"
  code: "0xfeca461e385c8fd2db5407d711519b033b3553b5"
  is: "contract"
  says: "the owner is a contract"
  for: [evidence-3, notes]
- id: "setrouter"
  call: "0xc03e6e0388f3bd488d0443cddc00fbb7c96c42f2"
  data: "0xae39a257000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xf45bf33c53b57749bb8ffe247773e2e3ea3004c9"
  is: "0x"
  override:
    "0xc03e6e0388f3bd488d0443cddc00fbb7c96c42f2":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000000": "0x0000000000000000000000000000000000000000000000000000000000000000"
        "0x0000000000000000000000000000000000000000000000000000000000000001": "0x000000000000000000000000f45bf33c53b57749bb8ffe247773e2e3ea3004c9"
  says: "called by the wallet once it has accepted the ownership, a change of router succeeds"
  for: [evidence-3, action, justification, notes]
- id: "setrouter-stranger"
  call: "0xc03e6e0388f3bd488d0443cddc00fbb7c96c42f2"
  data: "0xae39a257000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x2b5c74de"
  override:
    "0xc03e6e0388f3bd488d0443cddc00fbb7c96c42f2":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000000": "0x0000000000000000000000000000000000000000000000000000000000000000"
        "0x0000000000000000000000000000000000000000000000000000000000000001": "0x000000000000000000000000f45bf33c53b57749bb8ffe247773e2e3ea3004c9"
  says: "the same change from another account is refused"
  for: [evidence-3, notes]
- id: "accept"
  call: "0xc03e6e0388f3bd488d0443cddc00fbb7c96c42f2"
  data: "0x79ba5097"
  from: "0xf45bf33c53b57749bb8ffe247773e2e3ea3004c9"
  is: "0x"
  says: "the wallet 0xf45bf33c can accept the ownership of the pool"
  for: [evidence-3, action, justification, notes]
- id: "creator"
  code: "0xf45bf33c53b57749bb8ffe247773e2e3ea3004c9"
  is: "contract"
  says: "the wallet is a contract"
  for: [evidence-3, action, justification, notes]
- id: "version"
  call: "0xc03e6e0388f3bd488d0443cddc00fbb7c96c42f2"
  fn: "typeAndVersion()(string)"
  is: "LockReleaseTokenPool 2.0.0"
  says: "the contract calls itself LockReleaseTokenPool 2.0.0"
  for: [name, notes]
- id: "factory-name"
  source: "0xfeca461e385c8fd2db5407d711519b033b3553b5"
  file: "project/contracts/factories/AktionariatFactory.sol"
  line: 38
  has: "contract AktionariatFactory is Ownable {"
  says: "the owner is the AktionariatFactory"
  for: [evidence-3, notes]
- id: "offer"
  source: "0xfeca461e385c8fd2db5407d711519b033b3553b5"
  file: "project/contracts/factories/AktionariatFactory.sol"
  line: 335
  has: "TokenPool(c.pool).transferOwnership(owner_);"
  says: "the factory offers the pool's ownership to the issuer's account"
  for: [evidence-3, notes]
- id: "nochains"
  source: "0xfeca461e385c8fd2db5407d711519b033b3553b5"
  file: "project/contracts/factories/AktionariatFactory.sol"
  lines: [274, 275]
  has: "the pool owner adds chains as the issuer enables them"
  says: "the factory opens no chain on such a pool; its owner does"
  for: [notes]
- id: "wallet-clone"
  bytecode: "0xf45bf33c53b57749bb8ffe247773e2e3ea3004c9"
  has: "363d3d373d3d3d363d735a53af096873b65078e05c67ab79aa341f039f655af43d82803e903d91602b57fd5bf3"
  says: "the wallet is a minimal clone of 0x5a53af09"
  for: [evidence-3, action, justification, notes]
- id: "wallet-name"
  source: "0x5a53af096873b65078e05c67ab79aa341f039f65"
  file: "project/contracts/multisig/MultichainWalletMaster.sol"
  line: 9
  has: "contract MultichainWalletMaster is MultichainWallet, Initializable {"
  says: "0x5a53af09 is the MultichainWalletMaster multisig"
  for: [evidence-3, action, justification, notes]
- id: "wallet-call"
  source: "0x5a53af096873b65078e05c67ab79aa341f039f65"
  file: "project/contracts/multisig/MultiSigWallet.sol"
  line: 109
  has: "bytes memory returndata = call(to, value, data);"
  says: "on its signers' signatures, execute makes any call"
  for: [evidence-3, action, justification, notes]
- id: "wallet-signers"
  call: "0xf45bf33c53b57749bb8ffe247773e2e3ea3004c9"
  fn: "signerCount()(uint16)"
  is: 1
  says: "the wallet has one signer"
  for: [evidence-3, action, justification, notes]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-26
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2b33b-fa0f-725a-a1b0-d8c5caee876f, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: AktionariatFactory owns it and offered it to a one-signer MultichainWalletMaster, whose accept and later router change pass; no chain is open."
  claims: "eab541b675ab648c8ef3a6a26c48d6211cf0275df04ff5c2602708b5d7917f15"
related:
- offramp-26d3681d-commit-signer-quorum
- offramp-408428bc-ocr-don-ecdsa-signers
---

## What happens

This pool releases Tasos Test 6 Shares SHA on Ethereum when a CCIP off-ramp delivers a message. At the block it takes no message: no source chain is open. With forged keys of Chainlink's committees, a quantum attacker invents such messages as soon as the owner opens one.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0xc03e6e0388f3bd488d0443cddc00fbb7c96c42f2#code) acts only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5#code), which accepts messages on ECDSA signatures from 6 of 16 signers.
- The [pool](https://etherscan.io/address/0xc03e6e0388f3bd488d0443cddc00fbb7c96c42f2) refuses a message from that off-ramp: it lists no source chain.
- The pool's [owner](https://etherscan.io/address/0xfeca461e385c8fd2db5407d711519b033b3553b5) is still the Aktionariat factory that made it. It offered the pool to [a multisig wallet](https://etherscan.io/address/0xf45bf33c53b57749bb8ffe247773e2e3ea3004c9) with one signer, which can accept it and then change the router.

## Reviewer notes

### Mechanism

releaseOrMint validates the message: the token, no curse on the source chain, an off-ramp the router lists, a known remote pool, and the inbound limit. It would then pay the amount to the receiver. Off-ramp 0x26d3681d (CCIP 1.6) takes a root of messages on F+1 = 6 ECDSA signatures from a listed sender; the signatures and the sender's transactions are public, so their public keys are too. The release was simulated from that off-ramp and refused, because the pool has no source chain it can take messages from; every other account is refused too.

Rated MEDIUM: the issuer's wallet, a MultichainWalletMaster multisig with one signer, never accepted the pool's ownership from the Aktionariat factory that made it, but can still accept it and then point the pool at another router, so the fix is in its own administration's hands, but off-ramps that check a post-quantum signature have to exist first. Lowering the limits or removing the chains only slows or closes the pool and is no fix.

### Checks

- eth_getCode at block 26,700,000: 19,748 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xfeca461e385c8fd2db5407d711519b033b3553b5
- Sourcify and Etherscan for 0xc03e6e0388f3bd488d0443cddc00fbb7c96c42f2: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Inbound limits: none read, as no source chain is open.
- Who sets the limits: the owner. The factory opens chains only on a pool it deploys, so nobody can change them until the wallet accepts.
- No verified source: the behaviour rests on the reads and simulations above.

### History

- 2026-12-26: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-26: judgment written by script for #5421, from a read of every pool in CCIP's token registry; the router, limits and owner were first read by a second script, which also sent a forged message through the off-ramp.
- 2026-12-26: confirmed; the wallet the pool was offered to named for what it is, and checks added for both contracts and for its router change after it accepts.
