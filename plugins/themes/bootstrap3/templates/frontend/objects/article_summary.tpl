{**
 * templates/frontend/objects/article_summary.tpl
 *
 * Copyright (c) 2014-2024 Simon Fraser University Library
 * Copyright (c) 2003-2024 John Willinsky
 * Distributed under the GNU GPL v3. For full terms see the file docs/COPYING.
 *
 * @brief View of an Article summary which is shown within a list of articles.
 *
 * @uses $article Article The article
 * @uses $authorUserGroups Traversible The set of author user groups
 * @uses $hasAccess bool Can this user access galleys for this context? The
 *        context may be an issue or an article
 * @uses $showGalleyLinks bool Show galley links to users without access?
 * @uses $hideGalleys bool Hide the article galleys for this article?
 * @uses $primaryGenreIds array List of file genre ids for primary file types
 *
 * MODIFICADO DIRECTAMENTE PARA EL LAYOUT DE EMPRENDEDORES UNAM - FCA
 *}
{assign var=publication value=$article->getCurrentPublication()}
{assign var=articlePath value=$article->getBestId($currentJournal)}
{if (!$section.hideAuthor && $article->getHideAuthor() == \APP\submission\Submission::AUTHOR_TOC_DEFAULT) || $article->getHideAuthor() == \APP\submission\Submission::AUTHOR_TOC_SHOW}
    {assign var="showAuthor" value=true}
{/if}

<div class="articulo-item">
    
    <!-- Título del Artículo -->
    <h4>
        <a href="{if $journal}{url journal=$journal->getPath() page="article" op="view" path=$articlePath}{else}{url page="article" op="view" path=$articlePath}{/if}">
            {$article->getLocalizedTitle()|strip_unsafe_html}
        </a>
        {if $article->getLocalizedSubtitle()}
            <span class="subtitle" style="display:block; font-size: 0.85em; font-weight: 500; color: var(--color-text-muted); margin-top: 0.25rem;">
                {$article->getLocalizedSubtitle()|escape}
            </span>
        {/if}
    </h4>

    <!-- Autores del Artículo -->
    {if $showAuthor}
        <p class="autores">
            {$article->getCurrentPublication()->getAuthorString($authorUserGroups)|escape}
        </p>
    {/if}

    <!-- Contenedor de Acciones y Descargas -->
    <div class="articulo-actions">
        
        <!-- Número de páginas del artículo -->
        {if $article->getPages()}
            <span class="paginas">{$article->getPages()|escape}</span>
        {/if}

        <!-- Renderizado de Botones de Descarga (PDF / XML / HTML) -->
        {if !$hideGalleys && $article->getGalleys()}
            {foreach from=$article->getGalleys() item=galley}
                {if $primaryGenreIds}
                    {assign var="file" value=$galley->getFile()}
                    {if !$galley->getRemoteUrl() && !($file && in_array($file->getGenreId(), $primaryGenreIds))}
                        {continue}
                    {/if}
                {/if}
                
                {assign var="hasArticleAccess" value=$hasAccess}
                {if $currentContext->getSetting('publishingMode') == \APP\journal\Journal::PUBLISHING_MODE_OPEN || $publication->getData('accessStatus') == \APP\submission\Submission::ARTICLE_ACCESS_OPEN}
                    {assign var="hasArticleAccess" value=1}
                {/if}

                <!-- Identificación del tipo de archivo para aplicar la clase correspondiente de tu Figma -->
                {assign var="galleyLabel" value=$galley->getGalleyLabel()|escape}
                <a href="{if $journal}{url journal=$journal->getPath() page="article" op="view" path=$articlePath|to_array:$galley->getBestGalleyId()}{else}{url page="article" op="view" path=$articlePath|to_array:$galley->getBestGalleyId()}{/if}" 
                   class="{if $galley->isPdfGalley() || $galleyLabel|lower == 'pdf'}btn-pdf{else}btn-xml{/if}">
                    
                    {if $galley->isPdfGalley() || $galleyLabel|lower == 'pdf'}
                        <i class="bi bi-file-earmark-text"></i> PDF
                    {else}
                        <i class="bi bi-download"></i> {$galleyLabel}
                    {/if}
                </a>
            {/foreach}
        {/if}
    </div>

    {call_hook name="Templates::Issue::Issue::Article"}
</div>
