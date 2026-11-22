# libwebp

smooth_add_bundled_library(libwebp
	src/dec/alpha_dec.c
	src/dec/buffer_dec.c
	src/dec/frame_dec.c
	src/dec/idec_dec.c
	src/dec/io_dec.c
	src/dec/quant_dec.c
	src/dec/tree_dec.c
	src/dec/vp8_dec.c
	src/dec/vp8l_dec.c
	src/dec/webp_dec.c
	src/demux/anim_decode.c
	src/demux/demux.c
	src/dsp/alpha_processing.c
	src/dsp/cost.c
	src/dsp/cpu.c
	src/dsp/dec.c
	src/dsp/dec_clip_tables.c
	src/dsp/enc.c
	src/dsp/filters.c
	src/dsp/lossless.c
	src/dsp/lossless_enc.c
	src/dsp/rescaler.c
	src/dsp/ssim.c
	src/dsp/upsampling.c
	src/dsp/yuv.c
	src/dsp/alpha_processing_neon.c
	src/dsp/cost_neon.c
	src/dsp/dec_neon.c
	src/dsp/enc_neon.c
	src/dsp/filters_neon.c
	src/dsp/lossless_neon.c
	src/dsp/lossless_enc_neon.c
	src/dsp/rescaler_neon.c
	src/dsp/upsampling_neon.c
	src/dsp/yuv_neon.c
	src/dsp/alpha_processing_sse2.c
	src/dsp/cost_sse2.c
	src/dsp/dec_sse2.c
	src/dsp/enc_sse2.c
	src/dsp/filters_sse2.c
	src/dsp/lossless_sse2.c
	src/dsp/lossless_enc_sse2.c
	src/dsp/rescaler_sse2.c
	src/dsp/ssim_sse2.c
	src/dsp/upsampling_sse2.c
	src/dsp/yuv_sse2.c
	src/dsp/alpha_processing_sse41.c
	src/dsp/dec_sse41.c
	src/dsp/enc_sse41.c
	src/dsp/lossless_sse41.c
	src/dsp/lossless_enc_sse41.c
	src/dsp/upsampling_sse41.c
	src/dsp/yuv_sse41.c
	src/dsp/lossless_avx2.c
	src/dsp/lossless_enc_avx2.c
	src/enc/alpha_enc.c
	src/enc/analysis_enc.c
	src/enc/backward_references_cost_enc.c
	src/enc/backward_references_enc.c
	src/enc/config_enc.c
	src/enc/cost_enc.c
	src/enc/filter_enc.c
	src/enc/frame_enc.c
	src/enc/histogram_enc.c
	src/enc/iterator_enc.c
	src/enc/near_lossless_enc.c
	src/enc/picture_csp_enc.c
	src/enc/picture_enc.c
	src/enc/picture_psnr_enc.c
	src/enc/picture_rescale_enc.c
	src/enc/picture_tools_enc.c
	src/enc/predictor_enc.c
	src/enc/quant_enc.c
	src/enc/syntax_enc.c
	src/enc/token_enc.c
	src/enc/tree_enc.c
	src/enc/vp8l_enc.c
	src/enc/webp_enc.c
	src/utils/bit_reader_utils.c
	src/utils/bit_writer_utils.c
	src/utils/color_cache_utils.c
	src/utils/filters_utils.c
	src/utils/huffman_encode_utils.c
	src/utils/huffman_utils.c
	src/utils/palette.c
	src/utils/quant_levels_dec_utils.c
	src/utils/quant_levels_utils.c
	src/utils/random_utils.c
	src/utils/rescaler_utils.c
	src/utils/thread_utils.c
	src/utils/utils.c
	sharpyuv/sharpyuv.c
	sharpyuv/sharpyuv_cpu.c
	sharpyuv/sharpyuv_csp.c
	sharpyuv/sharpyuv_dsp.c
	sharpyuv/sharpyuv_gamma.c
	sharpyuv/sharpyuv_neon.c
	sharpyuv/sharpyuv_sse2.c)

target_include_directories(libwebp PRIVATE ${CMAKE_CURRENT_SOURCE_DIR})

if(MSVC)
	# libwebp takes Arm64EC for x64 and enables SSE and AVX2, which do not compile
	# for it. An empty config.h turns off that detection, leaving just NEON.
	if(SMOOTH_ARCH STREQUAL "arm64ec")
		file(GENERATE OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/config/src/webp/config.h"
			CONTENT "/* Intentionally empty, see libraries/libwebp/CMakeLists.txt. */\n")

		target_include_directories(libwebp PRIVATE "${CMAKE_CURRENT_BINARY_DIR}/config")
		target_compile_definitions(libwebp PRIVATE HAVE_CONFIG_H)
	endif()
endif()
