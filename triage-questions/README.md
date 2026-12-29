# Searches that answer open questions on triage entries (#6034)

Ethereum mainnet. Calls and logs come from ethPandaOps Xatu (`canonical_execution_traces`, `canonical_execution_logs`), state from an archive node.

## `breviseigen-9fc952bd`: who calls it

Every internal call to `0x9fc952bdcbb7daca7d420fa55b942405b073a89d`, blocks 19,000,000 to 26,733,000:

| Caller | Function | Transactions | Last block |
|---|---|--:|--:|
| `0x6150d2153d75a6b688ccae08ac432e3c65350ad3` (an account) | `verifyRequest` `0xe88e7868` | 401 | 20,586,961 |
| `0x63a825add2129410628a8561ddd059646fb49ab0` (Brevis's request contract) | `mustVerified(bytes32[])` `0xd1e34715` | 401 | 20,586,965 |
| `0x434621cfd8bcdbe8839a33c85ae2b2893a4d596c` (its registry coordinator) | `0x9926ee7d`, `0xa364f4da`: operators join and leave | 181 | 25,901,019 |
| four single calls: its proxy admin's upgrade, its owner's settings, one operator leaving | | 4 | 22,717,162 |

No other contract ever read a verified request here.

## `relay-5a2eb0cd`: who reads its results

Calls to `0x5a2eb0cdb4aa8253924a488a77edfd24bb64407f`, blocks 19,000,000 to 26,733,000: `relay()` from the account `0x5704054b33840335fe8533b308dd4c9c6bf62f72` (24 transactions), and `verify` from one contract, `0x6c15c9444facbec835a55131bc68373d88a37e61` (7). That contract is `FdcVerifierDVN`, a LayerZero verifier: it checks a message against the relay's stored result and then attests it on ReceiveUln302 `0xc02ab410f0734efa3f14628780e6e695156024c2`.

Applications that name that verifier: every `UlnConfigSet` event of ReceiveUln302 and ReceiveUln301 with its address, blocks 26,200,000 to 26,733,000. The verifier's first call is in block 26,283,213. Two:

| Application | Source chain | Setting | Owner |
|---|---|---|---|
| `0x1b5a184869ad208e736bfecf53560e9940c3e67f`, `MyOFT` | 30295 (Flare) | this verifier required, no other | `0x99e0770aa23caa9071b6112208297e7a8d8f8a4a` |
| `0x61a2b38ddaf220b9611fddcaaa56f0c23a587c12`, `Flare DVN e2e` | 30295 (Flare) | this verifier required, no other | `0xb4963a69d061c43fd8b8cbbc848bcabb591edfa6` |

## `contract-2f2370bc`: who reads its headers

Calls to `0x2f2370bc4e33c4cd8f21ece6327b58365f9b843e`, blocks 14,000,000 to 26,733,000: two accounts send `submitHeader`, and one contract, `0xc62826cc967a416d0fd67cd4a6178a8568530f7d`, reads `getStateRoot` (21 transactions, blocks 26,228,852 to 26,345,280). None of the contracts below has verified source.

- `0xc62826cc` checks a message for the endpoint `0xcd0729ab77adb282e1e962a61986aa496166eb3c`, which then calls the application `0x6834000de9bc4a058cd12832127784d7dc2bf30c` with `0xcaefca76`.
- The application hands messages to modules. Two were seen: `0x214d24ab7b7bdcb109e69334ee45c5419925fcdf`, which never held or moved a token, and `0xc89fb2281de5845c3806022f7579ce0a3b364096`, which took six tokens in, one transfer each, and never paid one out (Transfer events, blocks 26,200,000 to 26,733,000).
- An abstract run of the second module's code (the interpreter in `../self-replacing-signers/`) finds that its message function `0xcaefca76` writes storage and makes no call, so a message releases no token there.

So no contract was found that pays anyone on a header stored here. **Not covered:** modules that were never called.

## `contract-151c89a5`: which tokens it ever received

Transfer events to and from `0x151c89a5584a91d1b8369596dd4d671e2d53f833`, blocks 10,000,000 to 26,438,999: USDC in once (block 26,360,103) and out once (26,369,796); LINK in once (26,364,182) and out once (26,369,796). No other token.

## The PreimageOracle copies `8b6aa40c` and `9f1508bc`: which games read them

Contracts whose code names each oracle, blocks 19,000,000 to 26,733,000 (`canonical_execution_contracts`): one virtual machine each, created together with its oracle. Newer games take their virtual machine from the factory's settings, so the factories' `ImplementationArgsSet` events (topic `0xa47fcdf0…`) were searched for both machines too.

| Oracle | Virtual machine | Factory setting that names it |
|---|---|---|
| `0x8b6aa40c7fbef3f1d66959556d8c81646c4bdf15` | `0xe94733419359128180b424dd2aa1c18d156e176d` | HashKey Chain's factory `0x04ec030f362ce5a0b5fe2d4b4219f287c2ebde50`, game type 8, since block 26,639,965 ([transaction](https://etherscan.io/tx/0x585602afdd8af8da8e23ebe85bf881f438e0a5953b5518dd67675adf5d42a2d5)); still set in block 26,732,540. The chain's portal counts games of type 1 |
| `0x9f1508bc2a6a899481bd539811e75d1296a20bc5` | `0xd3021309fe0076bf1c19d0374176ed0006319163` | the factory `0x96123dbfc3253185b594c6a7472ee5a21e9b1079` (chain 60808), game type 1, set and replaced inside one transaction in block 25,988,816 ([transaction](https://etherscan.io/tx/0x6f54452af0caf09baf9e3c24b167cc850901088082dff2a244a5c39b1dee3bc7)). No game was ever created on it: the first game after that transaction is in block 25,988,869, under the replacement |
