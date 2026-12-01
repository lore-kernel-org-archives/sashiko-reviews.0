Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796148325;
	b=0sdMDvUJzw34V3nMlrOWvDFU1RF5qMfYoYe5r8NIyfAuEJH6ihsLiZeTpB8piZC0a4fk
	 NxragxgJ1VM+S9P2ZIKoXJnqVvq0nKA4pFyJIFvQVK/E93NMffHylBP9BXORdsxebppl3
	 tGGqcMTonGf2ITNIIICQuBHn0VHiWYbaWYNT337bvljuZI6ODy0cUDXF1NsG2LlpO0GoB
	 FmD0VVc3IadjxSebu3PJOYLS+TSlR8TIvFA4R9cnaSSR0NZQrQc4FiTRPRmUt2j5x4i2H
	 DfPQz8NrumifIHvbIa9F3mm5D9D3WyQPfvHIS6j+UBcQpfQNbFx49MgRiWzeMynAD8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148325;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=95WciFYBkN1dzlQSIRTm5FYWzZZUX5tPGncKNNxxMHQ=;
	b=NxwR4nvQuVl0GipLMPBcaQEPtdFSxAej1GDIXtvwhPp7UYtV+w9zHCqXmlyUHZNFislX
	 uoA5vElfx61miyxzST2yzITnct1a/r2zpyMdodq/rxdWXrfFggLeNqgZDoTd7ky/SHYjB
	 Cb+9NWtnUs2JMPTVaI844vq4nSQtEqajPPgnx/Q7BYJu55B5w4D9mx3/GkZAxWF6am7iF
	 jeBw6oTyINRj18xeUs2+UxGLxhs0SLf3GLwomShPTVjOBJziPZLg6Kis8eC+ODsw3GLkn
	 z3GsoRiqEFWNLV1W60xCez14sBhceoFOLGwMjmk3XlXqQYMxIF9jU4QCNMVlcchzA8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Urh3CxeK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 560CC606A31A
	for <sashiko-reviews@lists.linux.dev>; Tue,  1 Dec 2026 18:05:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Urh3CxeK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F27FF1F00898;
	Tue,  1 Dec 2026 18:05:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796148324;
	bh=95WciFYBkN1dzlQSIRTm5FYWzZZUX5tPGncKNNxxMHQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Urh3CxeK8iefhOaj8bASpyoCP43WmnAexd9dAdpv3QtrbYnc6xLzXl7IjnK0knVjd
	 wdmiFtSOVLsEcfLnk+P8y4MmgPXSK8ZXqi2MtTkvzP+UV8QrUcLWio/nGBiVGxEMgK
	 DBG/yNiwMTadp5VSzjxZBhpfPCUKFskXpZ/MIT/ZSYugd5mmyYsJuSlnkMXbld7P7e
	 PFmpvFGBMpznQun9K3nDcpnx/D4/292M8cs5AqltLofpdECo0Ur6IzuyZHoU0BQ4fZ
	 voJeYyKCpp6z4NWxxunrlwGRWa3doLZEgTq8ZwmPaTf3zWXVdI6vHoy5l7FlKGjMgw
	 HYYEfCdCVTASw==
Message-ID: <5961f1ee-78c7-4780-bb1e-5cefc067f39a@kernel.org>
Date: Tue, 1 Dec 2026 19:05:21 +0100
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/4] mm/slab: clear stale layout values in
 calculate_sizes()
Content-Language: en-US
To: Harry Yoo <harry@kernel.org>, sashiko-reviews@lists.linux.dev
Cc: Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
 David Rientjes <rientjes@google.com>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 "David Hildenbrand (Arm)" <david@kernel.org>, linux-mm@kvack.org,
 Chris Mason <mason@kernel.org>
References: <20261127-slab-ai-fixes-v1-0-cf13b6be6692@kernel.org>
 <20261127-slab-ai-fixes-v1-4-cf13b6be6692@kernel.org>
 <sashiko-outbox-238287@kernel.org> <aw2VqU98l6TQoQIC@thinkstation>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <aw2VqU98l6TQoQIC@thinkstation>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/30/26 16:31, Harry Yoo wrote:
> On Fri, Nov 27, 2026 at 09:16:00PM +0000, sashiko-bot@kernel.org wrote:
>> 
>> [Severity: Low]
>> Should SLAB_NO_MERGE be set on s->flags before the second calculate_sizes()
>> call rather than after it?
>> 
>> calculate_sizes() only sets SLAB_OBJ_EXT_IN_OBJ when the cache is
>> unmergeable:
>> 
>> mm/slub.c:calculate_sizes() {
>>     ...
>> 	if (slab_args_unmergeable(args, s->flags) &&
>> 			(aligned_size - size >= cache_obj_ext_size(s)))
>> 		s->flags |= SLAB_OBJ_EXT_IN_OBJ;
>>     ...
>> }
>> 
>> For a cache that was only unmergeable because of DEBUG_METADATA_FLAGS,
>> clearing DEBUG_METADATA_FLAGS and SLAB_OBJ_EXT_IN_OBJ before setting
>> SLAB_NO_MERGE makes slab_args_unmergeable(args, s->flags) return false
>> during the second calculate_sizes() call.  Even when the non-debug object
>> layout still has enough alignment padding, SLAB_OBJ_EXT_IN_OBJ is not
>> re-enabled and slab allocations fall back to separate slabobj_ext arrays.
> 
> True but I don't really care TBH :)
> It's fine either way (to me).

It will be cleaner to do as suggested, and I'm gonna respin anyway. Thanks!


