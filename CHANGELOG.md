# Changelog

## [1.8.1](https://github.com/anteo/zoe-ai/compare/v1.8.0...v1.8.1) (2026-11-29)

### Features

* **characters:** make pending deletions reversible ([65d5ff9](https://github.com/anteo/zoe-ai/commit/65d5ff92bb6b722ec38275bf719ce6723866c481))

### Bug Fixes

* **agents:** answer delegated requests directly ([1eea504](https://github.com/anteo/zoe-ai/commit/1eea504c1c05338b2b04f306891b564bf4fff4c3))
* **agents:** resume Zoe replies in the original chat context ([5e986f4](https://github.com/anteo/zoe-ai/commit/5e986f48da29f671cca9ac41f329f5f9347b8b03))
* **characters:** guard unsaved editor changes ([f758ddf](https://github.com/anteo/zoe-ai/commit/f758ddf44ff0523d39d6ab0a08b24590d1582d86))
* **chat:** shorten agent task previews ([580e690](https://github.com/anteo/zoe-ai/commit/580e6905e7e2b1f0c74d8a1ed003c3dcf93ded06))
* **seeds:** preserve existing character settings ([ed2b290](https://github.com/anteo/zoe-ai/commit/ed2b290f01444c2a0432e851a39950c36958f4b4))

## [1.8.0](https://github.com/anteo/zoe-ai/compare/v1.7.0...v1.8.0) (2026-11-28)

### Features

* **agents:** add Codex workspace delegation ([8e2b412](https://github.com/anteo/zoe-ai/commit/8e2b4129db5a2937cad5344357e2724f35761cc5))
* **agents:** expose progress in agent history ([c18ff44](https://github.com/anteo/zoe-ai/commit/c18ff44d5d0c9608a1f5a7448d8c17d3e82fdc95))
* **agents:** run delegated tasks in the background ([a6b03b1](https://github.com/anteo/zoe-ai/commit/a6b03b1190d9848c446441c78a7c75491439d993))
* **chat:** place agent runs in the conversation timeline ([d00a2d7](https://github.com/anteo/zoe-ai/commit/d00a2d7578ee6fee41e02a3ebdb82b0b9498b5e4))
* **chat:** show offscreen active agent runs ([85d28d2](https://github.com/anteo/zoe-ai/commit/85d28d26ec4763c86fe198fca5f0fa716c1657fc))
* **dev:** add interface preview ([b339cc4](https://github.com/anteo/zoe-ai/commit/b339cc4c235fb7d339b87426a00ab9e84fed8255))
* **dev:** simulate agent completion in the interface preview ([d13b9c7](https://github.com/anteo/zoe-ai/commit/d13b9c71e3fd29eb8cdd3a1063cb54c7e4214f17))

### Bug Fixes

* **agents:** delegate goals and report verified outcomes ([26e3976](https://github.com/anteo/zoe-ai/commit/26e39769633a5d945ab4097fb1ca69ee37cf3d53))
* **chat:** keep agent cards visible after refresh ([a6a58fb](https://github.com/anteo/zoe-ai/commit/a6a58fbc4eb261fe2917c226d48287ba344c8382))
* **chat:** preserve markdown when splitting replies ([c58b8f2](https://github.com/anteo/zoe-ai/commit/c58b8f2f8c054e9328834694e44c5745488f88f6))
* **chat:** show agent cards immediately after delegation ([bbde3d3](https://github.com/anteo/zoe-ai/commit/bbde3d3e49cdf58537fd39785d567b3f10d83aae))
* **chat:** show typing indicator for follow-up messages ([3377f66](https://github.com/anteo/zoe-ai/commit/3377f66394b3bc903cbd7bf8c1a9076de7d36456))

## [1.7.0](https://github.com/anteo/zoe-ai/compare/v1.6.0...v1.7.0) (2026-11-27)

### Features

* **agent-ui:** render compact tool activity ([4ad82f1](https://github.com/anteo/zoe-ai/commit/4ad82f1ede80902ddb9836e6e70c96e2f4c467cf))
* **agents:** delegate tasks with persistent dialogs ([6a8c10c](https://github.com/anteo/zoe-ai/commit/6a8c10c01c1c43d11b944dc20259ee71ad8e1de9))
* **ai:** add ChatGPT subscription image provider ([2f1c63f](https://github.com/anteo/zoe-ai/commit/2f1c63fe2ca2d165827da5712e59d78a37848bec))
* **chat:** support pasting images into composer ([0065b75](https://github.com/anteo/zoe-ai/commit/0065b757060bbfb034c8bf2eaa5322aabea7781e))
* **deploy:** add ChatGPT OAuth Kamal accessory ([16bc93f](https://github.com/anteo/zoe-ai/commit/16bc93fb320bf954e18d5d6b83eeb819d4c2aa39))
* **draw:** expose generated images to vision models ([2a1a858](https://github.com/anteo/zoe-ai/commit/2a1a85813d07d1696f7382b8e903874f301243d7))
* **workspace:** advertise workstation Git history ([f798226](https://github.com/anteo/zoe-ai/commit/f7982262db7bca064ac9d88aeeb823d5cf135065))

### Bug Fixes

* **ai:** emulate structured outputs for Ollama Cloud ([2d89750](https://github.com/anteo/zoe-ai/commit/2d897503145fa80d7b2d9bbfb1a2191ef371b22d))
* **ai:** enable DeepSeek vision attachments ([a6d2099](https://github.com/anteo/zoe-ai/commit/a6d20990bf36c18d4f79bb16145eb45df50eacfa))
* **ai:** handle malformed image sizes in OpenRouter provider ([1984023](https://github.com/anteo/zoe-ai/commit/19840234493117afe5b4b44a4a6eb492afcbcbe4))
* **ai:** namespace Ollama Cloud tool call IDs ([010b7bd](https://github.com/anteo/zoe-ai/commit/010b7bdd3a76397ddc95e28de028f519c6a6be40))
* **ai:** rescue tool execution errors and return them to the LLM ([8afd95d](https://github.com/anteo/zoe-ai/commit/8afd95d84d1156dcba8c086f4c47e03cd1f55c71))
* **ai:** synchronize model registry across processes ([79c2625](https://github.com/anteo/zoe-ai/commit/79c26258546f65129b5e9aebf678a5f23a8cf018))
* **chat:** clear obsolete agent cards on message changes ([d4df5f0](https://github.com/anteo/zoe-ai/commit/d4df5f0034f406ab3d7077a910c805e2cfb7c4b7))
* **chat:** prevent orphaned tool results after cancellation ([492174a](https://github.com/anteo/zoe-ai/commit/492174a677f8eb987beee33e89726da1d4cb298a))
* **chat:** show typing when delivering the reply ([c81b6b0](https://github.com/anteo/zoe-ai/commit/c81b6b0667da326184dd8dc11672efe9782e4db5))
* **chat:** show waiting indicator on message submission ([65ff1c3](https://github.com/anteo/zoe-ai/commit/65ff1c30f9dc90de7a16d60250796c70fb372304))
* **deploy:** pass ChatGPT OAuth proxy options correctly ([bbfa89f](https://github.com/anteo/zoe-ai/commit/bbfa89fb082b9c865b22387d8269afdfec3b3267))
* **dreaming:** trigger sessions with a user message ([faf598f](https://github.com/anteo/zoe-ai/commit/faf598f31fe39964ca9793f98453bf8396b5a353))
* **logging:** record empty assistant response metadata ([889bbb3](https://github.com/anteo/zoe-ai/commit/889bbb36f01cef323bedb2b3842f9c72a628eb91))
* **logging:** show bounded job error details ([8d78f23](https://github.com/anteo/zoe-ai/commit/8d78f23f305c698c2e4749e297f1a496f0ebab81))
* **settings:** establish process sync baseline at boot ([de0c42e](https://github.com/anteo/zoe-ai/commit/de0c42e7ba920ab292a8f2684797fe462e5bf17c))

## [1.6.0](https://github.com/anteo/zoe-ai/compare/v1.5.1...v1.6.0) (2026-07-29)

### Features

* **ai,settings:** add Ollama Cloud provider and configuration ([541c827](https://github.com/anteo/zoe-ai/commit/541c8279a3df6c8edf9e838b5aeef8418915cd8e))
* **zoe:** add GetChatHistory tool to agent ([7737d24](https://github.com/anteo/zoe-ai/commit/7737d240d36eb6cd5ac7dfaa94fa4c46b80061f4))

### Bug Fixes

* **ai:** skip fact extraction for dreaming sessions ([d9e32a1](https://github.com/anteo/zoe-ai/commit/d9e32a10d8d8d3ff9a442d5738b1c0d71b96222d))

## [1.5.1](https://github.com/anteo/zoe-ai/compare/v1.5.0...v1.5.1) (2026-06-19)

### Bug Fixes

* **ai:** avoid redundant playNextTtsAudio when playback starts ([af6c99a](https://github.com/anteo/zoe-ai/commit/af6c99a43bea30589698534e1adb3922649316f3))
* **ai:** move TTS speech trigger to respond job to speak entire message ([5dd153a](https://github.com/anteo/zoe-ai/commit/5dd153ae75d230209271ed1e2c2bfb8eccb70d76))

## [1.5.0](https://github.com/anteo/zoe-ai/compare/v1.4.0...v1.5.0) (2026-06-19)

### Features

* **ai:** add AI tools and MCP support to README ([e25c0ec](https://github.com/anteo/zoe-ai/commit/e25c0ecaab558ad7d75da91bf25e851dc5439c9f))
* **ai:** add dreaming session support to README ([9b20346](https://github.com/anteo/zoe-ai/commit/9b203467af1289b2ba280e7013e8333c75d109f9))
* **ai:** add speech generation support with Gemini, OpenAI, OpenRouter patches and Speech class ([cf7536f](https://github.com/anteo/zoe-ai/commit/cf7536f8cfcc433617d51cfdae68c034a6bad934))
* **ai:** add speech generation to UI ([6f887aa](https://github.com/anteo/zoe-ai/commit/6f887aaf5641912dff216a89bbe4f91d449f0e52))
* **ai:** add tool progress UI with streaming updates and development test tool ([6f4a9c3](https://github.com/anteo/zoe-ai/commit/6f4a9c3ff4b9329bac77151c8cfc6fea61b35679))
* **ai:** add two-way voice interaction support to README ([13e67fe](https://github.com/anteo/zoe-ai/commit/13e67febf276635bdb93bb68d32bcfbe3bcc3ecd))
* **ai:** add voice transcription support ([84b90e0](https://github.com/anteo/zoe-ai/commit/84b90e04bae8ae9e8a56921eabca009cd9c8c29f))
* **ai:** wrap MCP tools with proxy for progress tracking and streaming updates ([1f4b1aa](https://github.com/anteo/zoe-ai/commit/1f4b1aa3b17af722856d8814a116c6374615c7a3))

### Bug Fixes

* **ai:** fix fake_tool regex to allow empty arguments ([22801ae](https://github.com/anteo/zoe-ai/commit/22801aef607ed010a16d2263282aea17bacf01a7))
* **rack_attack:** increase test iterations to avoid false rate limit triggers ([b5db995](https://github.com/anteo/zoe-ai/commit/b5db995800575323f08ee2dce0f3aad498a55aaa))

## [1.4.0](https://github.com/anteo/zoe-ai/compare/v1.3.1...v1.4.0) (2026-06-15)

### Features

* **docker:** add Node.js runtime for JavaScript execution ([2a07988](https://github.com/anteo/zoe-ai/commit/2a079889e9c9b4c5c3e9d06b7dbe41a6543e3db0))
* **pwa:** enable PWA support with manifest, improve mobile layout ([271a86c](https://github.com/anteo/zoe-ai/commit/271a86c896915d0e587529a68e178df851078d67))

### Bug Fixes

* **ai:** add Gemini schema sanitization for OpenRouter provider ([6e58564](https://github.com/anteo/zoe-ai/commit/6e5856409365f3f94b16ae423434f8982983c2c7))
* **ru:** correct typo ([85af074](https://github.com/anteo/zoe-ai/commit/85af07485bb927ff28ebed221f40d58d42bc667e))

## [1.3.1](https://github.com/anteo/zoe-ai/compare/v1.3.0...v1.3.1) (2026-06-05)

### Bug Fixes

* **characters:** admin can't update not own characters ([917821f](https://github.com/anteo/zoe-ai/commit/917821fe2e7138987e6fb6afe6fd2476d0f85613))

## [1.3.0](https://github.com/anteo/zoe-ai/compare/v1.2.1...v1.3.0) (2026-06-05)

### Features

* **ai:** add dreaming sessions for AI characters ([88460be](https://github.com/anteo/zoe-ai/commit/88460be93d9dfc107cc88da2dbe65828ff6b361c))
* **ai:** add ManageOwnInstructions tool to Zoe agent ([6f4730e](https://github.com/anteo/zoe-ai/commit/6f4730e1bebeed38456452d2597739d46e2a67a6))
* **ai:** add postponed message queue and delivery for Zoe agent ([3524e96](https://github.com/anteo/zoe-ai/commit/3524e96864c7a851b222c3cfe3f974d9e9e9cb7b))
* **ai:** implement proactive message delivery with postponed flag and initiator tracking ([836a9e8](https://github.com/anteo/zoe-ai/commit/836a9e8a7803d9c0d75bded0c8c89f32671382b9))
* **ai:** rewrite Zoe's core personality instructions for more natural dialogue ([240363c](https://github.com/anteo/zoe-ai/commit/240363c2cd131e73f71c6c513e4ada20c68ac8d0))
* **docker:** add chromium and host.docker.internal for Kindly Web Search MCP server ([c75c6a9](https://github.com/anteo/zoe-ai/commit/c75c6a9f75e462cbfc566ceab6ce94bfa1525318))

## [1.2.1](https://github.com/anteo/zoe-ai/compare/v1.2.0...v1.2.1) (2026-05-26)

### Bug Fixes

* **compose:** remove exposed PostgreSQL port 5432 ([1eb8093](https://github.com/anteo/zoe-ai/commit/1eb8093d146f433f21f2fcaa5a3b3bbbd60260e1))
* **config:** make SSL configurable via RAILS_FORCE_SSL env variable ([8ef2208](https://github.com/anteo/zoe-ai/commit/8ef2208c101d439b598102e3855d411df3a5af3a))

## [1.2.0](https://github.com/anteo/zoe-ai/compare/v1.1.2...v1.2.0) (2026-05-26)

### Features

* **ai:** add fake provider and model patch for development ([2e57b51](https://github.com/anteo/zoe-ai/commit/2e57b511cd261b4fea807c830e14e45536dbf308))
* **ai:** add random delay to fake provider for realistic simulation ([10ca9b5](https://github.com/anteo/zoe-ai/commit/10ca9b5de8f47a4fe8c0275eb70ba62f31faeda4))
* **ai:** describe message attachments with AI agent and use in fact extraction ([54e0fa4](https://github.com/anteo/zoe-ai/commit/54e0fa452922d2406f54fb663642242c92c23ca8))
* **ai:** handle empty assistant responses with retries and localization ([52605f0](https://github.com/anteo/zoe-ai/commit/52605f096398ba01dc119cfb3188e3f212f24593))
* **users:** add time_zone attribute and message timestamps in user's timezone ([b666209](https://github.com/anteo/zoe-ai/commit/b6662092c2073ab497c4c640bdbc5c9bb99961da))

### Bug Fixes

* **ai:** do not destroy tool_call messages without content in RespondJob ([fbb9946](https://github.com/anteo/zoe-ai/commit/fbb99463dd179b3b21d7ea0ec1d2169b17b5d23e))
* **ai:** refactor job mission control to handle multiple executions per model ([9c772a8](https://github.com/anteo/zoe-ai/commit/9c772a840526bc23f599d08d31339323855d0f98))
* **ai:** return original message when segmentation yields empty list (fixes short messages case) ([e30205e](https://github.com/anteo/zoe-ai/commit/e30205ead9ce5a07f8801b34b32512e43791d41e))
* **ai:** use tool_call_id.present? to avoid "Text and attachments cannot be both nil" exception in replayable_for_llm? ([2ce1719](https://github.com/anteo/zoe-ai/commit/2ce17191d186764100389953879d2d5385f80aa9))
* **chat:** prevent stale AI replies and harden placeholder rendering ([647c51d](https://github.com/anteo/zoe-ai/commit/647c51d17c43b47e695c03f2efb026ca8886a484))
* **logging:** handle Regexp::TimeoutError in Faraday logging formatter ([8362154](https://github.com/anteo/zoe-ai/commit/836215443ee95958f94b233e19374b3ad5fd5bb6))

## [1.1.2](https://github.com/anteo/zoe-ai/compare/v1.1.1...v1.1.2) (2026-05-21)

### Bug Fixes

* **ai:** add mask and params parameters to paint and refactor OpenRouter provider (after ruby_llm upgrade) ([d795331](https://github.com/anteo/zoe-ai/commit/d79533193a28b8ebee910b6768f306e5de8ac71d))
* **ai:** exclude error messages when extracting facts ([60d79a2](https://github.com/anteo/zoe-ai/commit/60d79a24385a639f94f9b462df0ffa517d510a33))
* **ai:** rename on_end_message callback to after_message ([1ffd14b](https://github.com/anteo/zoe-ai/commit/1ffd14b8ee387fe0ee9852728c9cd68479fade96))

## [1.1.1](https://github.com/anteo/zoe-ai/compare/v1.1.0...v1.1.1) (2026-05-20)

## [1.1.0](https://github.com/anteo/zoe-ai/compare/v1.0.2...v1.1.0) (2026-05-19)

### Features

* **rate-limit:** add Rack::Attack throttling rules and integration tests ([6393f34](https://github.com/anteo/zoe-ai/commit/6393f34e2de5e817e8e24ed7c910a226e1cfe684))

## [1.0.2](https://github.com/anteo/zoe-ai/compare/v1.0.1...v1.0.2) (2026-05-18)

## [1.0.1](https://github.com/anteo/zoe-ai/compare/v1.0.0...v1.0.1) (2026-05-18)

## 1.0.0 (2026-05-18)

### Features

* add character bio field, sync on Turbo render, and improve UI details ([381de3e](https://github.com/anteo/zoe-ai/commit/381de3e8e05b1335183ee56e6e2a4f8c39fdb7cc))
* add character sharing via email with author ownership tracking ([346d4f5](https://github.com/anteo/zoe-ai/commit/346d4f5a5156c2616f681678812bc60abc17b7c2))
* add EnqueueFactAggregateSummariesJob to handle pending and failed summaries, decoupling enqueue from aggregation actor ([15caad2](https://github.com/anteo/zoe-ai/commit/15caad2c4a14769ac670f20bba272b1d1e11a37c))
* add self-registration setting and enforce when disabled ([fb5bbe3](https://github.com/anteo/zoe-ai/commit/fb5bbe33d4840284938e770373ca628945545962))
* **admin:** integrate Mission Control jobs dashboard as embedded modal ([aff35c5](https://github.com/anteo/zoe-ai/commit/aff35c539588294a6b4bdb312366504ad3b43991))
* **admin:** replace ConsoleLogger with persistent SystemLogger and level filtering ([02f304a](https://github.com/anteo/zoe-ai/commit/02f304a57acc52ea9d8c7e1edfac520af66e334b))
* **agents:** add settings section with CRUD and datatable component ([f4d28ae](https://github.com/anteo/zoe-ai/commit/f4d28aee68bbec443893256161edcf78f552d139))
* **characters:** migrate facts section to datatable component ([04923bc](https://github.com/anteo/zoe-ai/commit/04923bc77d4d52536c667eb1fa5e030f9ffbd16e))
* **characters:** restrict name editing for characters with facts or chat messages ([f56ab61](https://github.com/anteo/zoe-ai/commit/f56ab61a4092ce60f957893ccae53b313d5d8e45))
* **datatable:** add reusable datatable component with pagy, ransack, and Turbo Streams support ([a2dc615](https://github.com/anteo/zoe-ai/commit/a2dc615a9b22f4977087bc0401fabd6caa402f32))
* enable aggregate_persistent_facts recurring job ([7819bbf](https://github.com/anteo/zoe-ai/commit/7819bbf6e314a26c26f98727e4c46c6dfcd02b54))
* **instructions:** extract reusable editor component and add AI instructions settings section ([1e55bc3](https://github.com/anteo/zoe-ai/commit/1e55bc318089a8cc6797eb7c0a13e43832da9fec))
* **memory:** scope facts and aggregates by chat partner ([f97ff6c](https://github.com/anteo/zoe-ai/commit/f97ff6cf02f7a7e5c52492ae29e804f6b24ee024))
* **messages:** add error role for system error messages and exclude from LLM ([301efb7](https://github.com/anteo/zoe-ai/commit/301efb7f0fd3e6c1c0f37c74e786c7f4b2cb7f54))
* **models:** track stale registry entries and hide unavailable models ([f16cafa](https://github.com/anteo/zoe-ai/commit/f16cafa7ad51e576c62d56f193d8c1a4dd462e61))
* **profiles:** wrap name fields in responsive grid layout ([7ad6205](https://github.com/anteo/zoe-ai/commit/7ad6205c5791bda8b147cc7863d4af120dcdbdf6))
* **prompt:** restructure Zoe identity context with relation metadata ([6c29b6a](https://github.com/anteo/zoe-ai/commit/6c29b6ab72bc2f48b4f55c9da877444e0e663929))
* **routes:** redirect unauthenticated root to login ([168cf0e](https://github.com/anteo/zoe-ai/commit/168cf0ed9c0537f628786155eb3aa9826a812a57))
* **settings:** add MCP servers section with CodeMirror JSON editor and threaded sync ([df8f4ec](https://github.com/anteo/zoe-ai/commit/df8f4ecfe8bd323b40409fae329553b4220c88d5))
* **settings:** add model autocomplete and unified settings form flow ([6d4e1b3](https://github.com/anteo/zoe-ai/commit/6d4e1b3d67cb2be57b45c8c2a35b0db4a8b659fc))
* **settings:** finish settings forms and defaults ([4e0daed](https://github.com/anteo/zoe-ai/commit/4e0daed32be1df19c60889ea352024bc2a5d7570))
* **settings:** improve settings form presentation ([6d4ba53](https://github.com/anteo/zoe-ai/commit/6d4ba532e497be93d3b18a62728e04bf06d1e06f))
* **settings:** refine settings copy and layout ([149bd6d](https://github.com/anteo/zoe-ai/commit/149bd6d2748164296e9de888bc7268a5af9b85e0))
* **settings:** replace MCP servers table with datatable component ([8534608](https://github.com/anteo/zoe-ai/commit/8534608815cc78fca234dff8bf5cfe5a4c39d779))
* **theme:** extract theme picker into dedicated controller ([b0ca27d](https://github.com/anteo/zoe-ai/commit/b0ca27d7caf434e1bb01d325c4f15deb01cb90b5))
* **ui:** add search to chat history drawer ([676033a](https://github.com/anteo/zoe-ai/commit/676033ab3a8d9429ab5392820be84e98a5d245de))
* **ui:** allow admins to delete chats from history drawer ([c78fcfe](https://github.com/anteo/zoe-ai/commit/c78fcfe8e3cc817dfcac50e0fd6d4ac79f9bc692))
* **ui:** migrate modal interactions to turbo stream stack ([9706687](https://github.com/anteo/zoe-ai/commit/9706687b555b52a1d35f81ee597297f7e0213e3a))
* **ui:** replace custom history drawer with DaisyUI drawer and keyboard navigation ([c777900](https://github.com/anteo/zoe-ai/commit/c777900cbe41f02eea766f2df5718fd936a907e5))
* **ui:** replace vistaview with photoswipe for lightbox and add image dimensions ([01d2948](https://github.com/anteo/zoe-ai/commit/01d294870f457b13ee2012ed707fcbb9abeca731))
* **users:** skip email confirmation for first user ([e1e0fb6](https://github.com/anteo/zoe-ai/commit/e1e0fb65027b337f0887f2b306c6f0c26cfa5feb))

### Bug Fixes

* **agents:** disable blank model validation that caused premature error ([e221c5e](https://github.com/anteo/zoe-ai/commit/e221c5e5be612f3222ba1682270a3dd7bcc5e405))
* **chat-input:** prevent duplicate message submission on rapid Enter presses ([9422935](https://github.com/anteo/zoe-ai/commit/94229353e9a45188eebac5a518af8896aed2b957))
* **chats:** handle RubyLLM errors in token usage gauge and model resolution ([4fccd8d](https://github.com/anteo/zoe-ai/commit/4fccd8d419b975879d2964fd1416964293e553f8))
* **chats:** only run CloseStaleChatsJob in development ([952fe06](https://github.com/anteo/zoe-ai/commit/952fe060b707ff8dcbadec09a218239e4e35b3c3))
* **db:** remove unused vector extension from migration and schema ([eef577e](https://github.com/anteo/zoe-ai/commit/eef577e94e9a4bf67759d1f1d694036308ae4df9))
* **jobs:** prevent responding to non-replayable messages ([7424fcb](https://github.com/anteo/zoe-ai/commit/7424fcb01c67ad250156e3f28e4a24aa7e68f835))
* **logger:** pass logger to AI actor calls in jobs ([3f9dd40](https://github.com/anteo/zoe-ai/commit/3f9dd409bc9538035f5ba4836bf9bb70d2b76779))
* **logger:** pass logger to AI actor calls in jobs ([5a7f164](https://github.com/anteo/zoe-ai/commit/5a7f16456c8caa19499f75935a67ac71ce101b53))
* **logger:** support block/progname arguments and add source to job logs ([17ddbe0](https://github.com/anteo/zoe-ai/commit/17ddbe02911df993034d58c51feedeaeb0f30874))
* **models:** correct context lengths to powers of two and reduce max output tokens for some models ([8d5bc35](https://github.com/anteo/zoe-ai/commit/8d5bc351277d1c66a6b4a7b36c32d4ed971c9e0d))
* **models:** enforce not null on anchor_month and facts attributes ([e5a6562](https://github.com/anteo/zoe-ai/commit/e5a65627ecaf05e29ef29d1648ec2d98ed099ab3))
* **models:** use dependent :destroy for fact associations ([38c5677](https://github.com/anteo/zoe-ai/commit/38c56776b52c8097fb7d644e9ffe3b143be689b9))
* refactor DeepSeek patches into a single provider patch and update capabilities with dynamic pricing and reasoning detection ([a8e4688](https://github.com/anteo/zoe-ai/commit/a8e46887436c09546885853d4b21faa96f24e54c))
* **ui:** add turbo_frame to profile menu logout link ([0655bc8](https://github.com/anteo/zoe-ai/commit/0655bc85300d67a1857539dce47692ac1a9c9f8f))
* **ui:** refresh current chat view when deleted from history ([fb3df00](https://github.com/anteo/zoe-ai/commit/fb3df0067ba6d29ebbaaf018b2613c052a64ccba))
