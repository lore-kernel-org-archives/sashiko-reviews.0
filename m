Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796071884;
	b=OO5HZU+Pma3zhsz6xOrfVt4xiW1/qQrtWFYItB1HAw99fI6uqb4ykfKiSqtyv+2WIzpb
	 aFCR6a+5kXhDQ1ZBxG6v/6JUY/+we4ZQJ5341JIOTnO09sPKKA1guF1BcEC3Ipa+d8t1T
	 hHh/15FcHfUXbcKtdCzpH5mIqWhVGcqM1akjgwdisx42z/VITkGdQgYsFfyJUosn6xI9c
	 vQY9WSQqmi/xRF951PyRnkJV8IqLYgwb7x29aaJlUh1GKJr3uu+7J7TrvZOzh8Ogj8jT6
	 1hzEnkKV/uo6/4qnxrCrynij4hnOzp86jqBoDDwwTCiMSWN4kxrHAiaVmr1Z4HOD4Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796071884;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Stat-Signature:
	 X-Spam-Status:X-Rspamd-Server:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=071nBFBOpVqCIIEm6DN+p557oLJz0VdHn0+aVf479SU=;
	b=rYBcJ53JSaWfydcDAabiU4UDjsjF1yHGP4/w1vH5nIOZxucyS1SCBc8FZs1r1Svm41y8
	 1P7jMGgskwsIDPmY/7B9RfpF8BsaqZUtWj3RvFzvGGC3uRyMoJC07ob4MpdMRlrJBrXDD
	 R8mM556vizSjN/B09Ig6MFt96gevjnmRZBBxg62Y6VgHwMk9bv77GjE3pJ6Q3h/sg5qca
	 ZYi+snEKKbD4IXthWX4hrSy1oCnKy/skN0MF0di0qwcccHCNp7a5PgT1Vj5yk3Q6xl3fV
	 mr8vn73z8RkmifNCSxq2tWwnC8vJ//KOSYU/vo9GMmQRuIrpCfVnn7C5xtXKYFMXOPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=xQn66m1r;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 577AB606A327
	for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 20:51:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 577AB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=xQn66m1r
Received: from omf14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 2566E80BED;
	Mon, 30 Nov 2026 20:51:22 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf14.hostedemail.com (Postfix) with ESMTPA id 55F2D30;
	Mon, 30 Nov 2026 20:51:20 +0000 (UTC)
Date: Mon, 30 Nov 2026 15:51:19 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Crystal Wood <crwood@redhat.com>
Cc: sashiko-reviews@lists.linux.dev, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v7 06/10] tracing/osnoise: Reset cleanup
Message-ID: <20261130155119.3a67474c@gandalf.local.home>
In-Reply-To: <8e121bf5d3e3dc1d0afe7dcc18f6feb68fae9ee8.camel@redhat.com>
References: <20261113064103.3041704-1-crwood@redhat.com>
	<20261113064103.3041704-7-crwood@redhat.com>
	<sashiko-outbox-212339@kernel.org>
	<8e121bf5d3e3dc1d0afe7dcc18f6feb68fae9ee8.camel@redhat.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 55F2D30
X-Stat-Signature: wj1di4tbnrxqf8afdoggzn45mrmbarg9
X-Rspamd-Server: rspamout03
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/3Nn7I/i8pH+AR38w15So9PUL9ptogOfc=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=071nBFBOpVqCIIEm6DN+p557oLJz0VdHn0+aVf479SU=; b=xQn66m1rwfTagVnJ7FBDT9h1c4mKWeGKe+BKZstnZCaOLGp3zFv82IYcsQovGvtoPCTNyjSsOTroejGdkY8ET8GlddVkK7wIQuNfTTVbJBxWAhIkMDvW5RMj3QepaMJMyKSY1Q5CUhzvu8ZNiepZv8j7+264CSGlAmTZg9ty10g=
X-HE-Tag: 1796071880-399416
X-HE-Meta: U2FsdGVkX191p7wevjSfjlR49WMGCnhaomB6xEdGNpjDT9pVAxkasyU5Uy8wMK946scNBMa+abmaO0S8wcGaFaJTntnvD93/1Y7xgwmd3pm87HOBvKQks94L1AFISNvqsMkrFoWneZsO1KbmOaew9LhWROb3HHnLjphrLCQW4fyIAwKzyGuMleEjSRd8WDS//9b/O5tC1/jkdqQKT0IBSjrsekM+zjiGsSg1RdM9vK7WEs7XRQplcko4dAC2lniN+w+Nkb931m0nr4XdVFkwLKvCAkDThTG11hAXMQHyWaQKKLHvM8aKZBRUWI7iT80mQKljV9yZw4u8Mrui7Snw97WplzF7XIr0

On Fri, 13 Nov 2026 14:38:48 -0600
Crystal Wood <crwood@redhat.com> wrote:

> True, but not a new problem other than that we have a new way of
> detecting it.  I can send a followup patch once I return (I'll be away
> for the next three weeks).

Hi Crystal,

I'm removing this series from my queue and will wait for v8.

Thanks!

-- Steve
