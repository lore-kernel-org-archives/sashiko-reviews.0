Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798577789;
	b=O9Ns1DqOMPMPVeNUrmkhNNw7GoOxZx5l1ddK6KKFEEzu/Pgb/mj8iWOfdO8MWUHNuhEC
	 yjLTE4CW+AGw6+EnmuuQPIhdD3rcNQ5eblminhDQBU3SmwBKWKeR61sAz/GmJtysCc4Sp
	 puzYqkOguA/wKRx/N3jMfDw9r2fZAITbkrRGbueeYaJtBs/X1ukYJZhzXQDkZf730nlcJ
	 XLkCvGUFRDzTd6Z3h5+unffGDA3B5Torjf36p48Fg5LPXPi8GiR3++ZGQIsn3WzNVrs1p
	 ni/f8BqqOl5VghF1oTWrd4ns6rXz167qAtOjgoeFlCY8kRFIbdMkp4sHaVTqsBrEpBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798577789;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:References:Cc:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=LcojvEjQ0EWbYn5lWufebBQYzbMcE9A9MbZIa307D/E=;
	b=OOVRTT/3he0ke9qN7thR4hmIbMa3NSgws50tHhWJdAOK063bsacLCwLRokAw8EQ24SGq
	 ty3/5GlIHGz6fMFLpTtDvT+w2CUsOctBGDBbsULJTYOaWlW/ySOgzd1H2tEmvrHd5q8C8
	 LTqnULhP2/PyFspyNRD6mOhpVpzGMlIegbZVNnA3MWcXViXklWHP4mLxEJsBhNIL7rvA+
	 UFdAfYCaw0ZrWSNp1XeV3850DF+g4b0vlVAu3OdwFFdcqfB9aZ6rfD9HTfvaMka/NNsgA
	 ByYltXvOgrCEzKh470VDkW7scsCPm7s8/NIpTmLfXd/1QIDbEHRN3qYZD+S9wkBmkYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=qjOQzByu;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C682606A335
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 20:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C682606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=qjOQzByu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=LcojvEjQ0EWbYn5lWufebBQYzbMcE9A9MbZIa307D/E=; t=1798577788; x=2113937788; 
	b=qjOQzByuxSID90lJo34p2kNJtc8WWzoKCb1yxU9m5mtraE1HBc5K0MZRlO3ayOzslfGI42HjdKj
	PiJtvvjyJOPED81QoobCX86WEmTOmZ4rLw8dUpZr+Uy7I0IaxQdP9QpdTyk11dazkP0yaIPtbi/ek
	B17QoL7Z5WuzmwqTyfc998u0Hy0BmF3KVEhIRv5h9fIQfJG/LWHfqKg1eRGlirlysRdLt2R8y8dyW
	rZcPOnAp9LhJm1dnBraTPr1AaqX0kFK2ug+NIPwLh93rUy6EjPHnoqSe+OJdDVJZZYTN8FQ8CxBga
	sgTZsZAtJDCTlk8hot8G0u1gcJ3m/7nn2Zbw==;
Received: from 200-207-32-218.dsl.telesp.net.br ([200.207.32.218] helo=[192.168.15.3])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <gpiccoli@igalia.com>)
	id 1xieF9-0000000B9d0-07td;
	Tue, 29 Dec 2026 21:56:27 +0100
Message-ID: <ca6f9baa-9b4d-2c07-bd9f-80ec4b47d2ef@igalia.com>
Date: Tue, 29 Dec 2026 17:56:24 -0300
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.15.1
Subject: Re: [PATCH] tracing: Add panic event trigger
Content-Language: en-US
To: sashiko-reviews@lists.linux.dev
References: <20261223234849.118957-1-gpiccoli@igalia.com>
 <sashiko-outbox-286661@kernel.org>
Cc: linux-trace-kernel@vger.kernel.org
From: "Guilherme G. Piccoli" <gpiccoli@igalia.com>
In-Reply-To: <sashiko-outbox-286661@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 23/12/2026 21:00, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 7 potential
> issues to consider:
> - [High] tracing: panic_trigger() recurses in vpanic() and breaks NMI
>   kdump
> - [Medium] tracing: panic trigger docs claim commit for soft-disabled
>   events
> - [Medium] tracing: trigger_panic_cmd inherits broken :count UAPI
>   semantics
> - [Medium] tracing: panic trigger skips co-registered post-triggers in
>   LIFO list
> - [Medium] tracing: trigger_panic_cmd lacks capability check in
>   delegated tracefs
> - [Low] tracing: broken ftrace_dump_on_oops doc reference in events.rst
> - [Low] tracing: panic trigger missing from tracefs readme_msg in
>   trace.c
> --

Thanks for the thorough review, very useful!

Here is the V2:
https://lore.kernel.org/r/20261229205447.317002-1-gpiccoli@igalia.com/
Cheers,


Guilherme
